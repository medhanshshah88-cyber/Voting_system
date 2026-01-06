//SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.0;
contract voting
{
    mapping (address=>bool) public voter_vote;
    uint vote_1=0;
    uint vote_2=0;
    function vote(uint _candidateId)  public{
        require(!voter_vote[msg.sender],"You have already voted");
        require(_candidateId>=1 && _candidateId<=2,"Invalid candidate id");
        voter_vote[msg.sender]=true;
        if(_candidateId==1){
            vote_1++;
        }else if(_candidateId==2){
            vote_2++;
        }
    }
    
    function getVotes() public view returns(uint _1,uint _2){
        return(vote_1,vote_2);
    }
}