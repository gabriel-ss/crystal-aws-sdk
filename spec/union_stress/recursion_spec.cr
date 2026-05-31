require "../spec_helper"
require "../../src/aws-sdk/unionstressjson"

# Direct self-reference, mutual reference, and recursion through a
# struct/list.

describe "AWS::UnionStressJSON recursive unions" do
  it "round-trips a 5-level recursive union through JSON" do
    leaf = AWS::UnionStressJSON::RecursiveUnion::Variants::Leaf.new(42)
    current : AWS::UnionStressJSON::RecursiveUnion::Type = leaf
    5.times do
      current = AWS::UnionStressJSON::RecursiveUnion::Variants::Nested.new(current)
    end

    json = AWS::UnionStressJSON::RecursiveUnion.to_json(current)
    decoded = AWS::UnionStressJSON::RecursiveUnion.from_json(json)

    depth_decoded = 0
    walker = decoded
    loop do
      case walker
      in AWS::UnionStressJSON::RecursiveUnion::Variants::Nested then depth_decoded += 1; walker = walker.value
      in AWS::UnionStressJSON::RecursiveUnion::Variants::Leaf   then walker.value.should eq 42; break
      in AWS::UnionStressJSON::RecursiveUnion::Unknown          then fail "unexpected Unknown"
      end
    end
    depth_decoded.should eq 5
  end

  it "supports mutual recursion A -> B -> A -> terminal" do
    terminal = AWS::UnionStressJSON::MutualA::Variants::Terminal.new("end")
    via_b = AWS::UnionStressJSON::MutualB::Variants::GoA.new(terminal)
    top : AWS::UnionStressJSON::MutualA::Type = AWS::UnionStressJSON::MutualA::Variants::GoB.new(via_b)

    case top
    in AWS::UnionStressJSON::MutualA::Variants::GoB
      b = top.value
      case b
      in AWS::UnionStressJSON::MutualB::Variants::GoA
        a = b.value
        case a
        in AWS::UnionStressJSON::MutualA::Variants::Terminal then a.value.should eq "end"
        in AWS::UnionStressJSON::MutualA::Variants::GoB,
           AWS::UnionStressJSON::MutualA::Unknown then fail "expected Terminal"
        end
      in AWS::UnionStressJSON::MutualB::Variants::Terminal,
         AWS::UnionStressJSON::MutualB::Unknown then fail "expected GoA"
      end
    in AWS::UnionStressJSON::MutualA::Variants::Terminal,
       AWS::UnionStressJSON::MutualA::Unknown then fail "expected GoB"
    end
  end

  it "round-trips a 3-leaf tree through JSON" do
    leaf1 = AWS::UnionStressJSON::TreeUnion::Variants::Leaf.new(1)
    leaf2 = AWS::UnionStressJSON::TreeUnion::Variants::Leaf.new(2)
    leaf3 = AWS::UnionStressJSON::TreeUnion::Variants::Leaf.new(3)
    branch = AWS::UnionStressJSON::TreeBranch.new(children: [leaf1, leaf2, leaf3] of AWS::UnionStressJSON::TreeUnion::Type)
    tree : AWS::UnionStressJSON::TreeUnion::Type = AWS::UnionStressJSON::TreeUnion::Variants::Branch.new(branch)

    json = AWS::UnionStressJSON::TreeUnion.to_json(tree)
    decoded = AWS::UnionStressJSON::TreeUnion.from_json(json)

    case decoded
    in AWS::UnionStressJSON::TreeUnion::Variants::Branch
      children = decoded.value.children
      children.try(&.size).should eq 3
      children.try(&.[0]).should be_a(AWS::UnionStressJSON::TreeUnion::Variants::Leaf)
    in AWS::UnionStressJSON::TreeUnion::Variants::Leaf,
       AWS::UnionStressJSON::TreeUnion::Unknown
      fail "expected Branch"
    end
  end

  it "round-trips a deeply nested 8-level tree" do
    inner : AWS::UnionStressJSON::TreeUnion::Type = AWS::UnionStressJSON::TreeUnion::Variants::Leaf.new(99)
    8.times do
      branch = AWS::UnionStressJSON::TreeBranch.new(children: [inner] of AWS::UnionStressJSON::TreeUnion::Type)
      inner = AWS::UnionStressJSON::TreeUnion::Variants::Branch.new(branch)
    end

    json = AWS::UnionStressJSON::TreeUnion.to_json(inner)
    decoded = AWS::UnionStressJSON::TreeUnion.from_json(json)

    depth = 0
    cur = decoded
    loop do
      case cur
      in AWS::UnionStressJSON::TreeUnion::Variants::Branch
        depth += 1
        kids = cur.value.children
        fail "branch had no children" if kids.nil? || kids.empty?
        cur = kids[0]
      in AWS::UnionStressJSON::TreeUnion::Variants::Leaf
        cur.value.should eq 99
        break
      in AWS::UnionStressJSON::TreeUnion::Unknown
        fail "unexpected Unknown"
      end
    end
    depth.should eq 8
  end
end
