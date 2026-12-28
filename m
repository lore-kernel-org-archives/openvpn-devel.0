Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6041606A335
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 16:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GKT2CPgy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bzOYiqSo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LITHdO1R;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YYAMlHVW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/RpuazP2guJ6SVvayKo69j24u2hXYkM3Zsv/Vz4FifM=; b=GKT2CPgy136yQKBEat0L5Mk4sF
	YMyOzXrLbleoctG6/EgNKQRuzZReqmEs0AW2ei5o8FHvFQjcJZgD5FEPUsp3icmfASjLi6KqF4vCN
	GHLEUOD0EKzAgHnhimkd67/HQpGhcPUIL75lIAqFNu//Qrks97zo//C9h52s+OjdYkcs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiDHY-0000000025M-0Qxz;
	Mon, 28 Dec 2026 16:09:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiDHX-0000000025F-0Ut5
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 16:09:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xEEqHTQjxwyfr6BvTBa2vDU257zYqpmoyGH4LBonM30=; b=bzOYiqSoJvMYZb0vIScbnbHP6S
 O8FmG5XwUeorxme3wTTs6CZzc7hbFaE7c2nHYFuloXI6IuvAHJ/y/mKbab1Go1qzzzAfpA1pZ4e6p
 TwvAT9JVADfIGhTMGb+4DBRNQ8buSkufet6H99XH6k42/9diwrFjnVowr/9erGdg6PLQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xEEqHTQjxwyfr6BvTBa2vDU257zYqpmoyGH4LBonM30=; b=LITHdO1Ruwmho3v+Ob4PfXbJp+
 vwTfsbLWGrC2fDGqpuIMbs1XR+KR4gfGUP1Og+OGR9jAh1ZzAtqKaskC2hky2QlzjhN5j83qag93e
 TeHA8H9e5hEA2cLmNsSK055Kf+l57qgbJBLpBqUGQp705jyD3YZA6dnfVeum51Yk6vmg=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiDHW-000000005cm-0eSy for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 16:09:07 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso1658504f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 08:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798474139; x=1799078939; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xEEqHTQjxwyfr6BvTBa2vDU257zYqpmoyGH4LBonM30=;
 b=YYAMlHVW7Oc76VrVS7EASY4Kww803UpwHTOdjBx0aIbX2rNBacJ6p/5G21TZXuCC/R
 ALMYfGkBiulPxY+fruF1kj75HGVshBfl2YeecqRAIdegSAswrDNqlXDt0hmAE5QY0rIf
 uBf6cEwl73VmjssU/yml+K9Hk54mSDGJSCN1E1EXP5AuxeH3guUFJ3mVFp38iN/24gAB
 xYsUCjQPbcjRBuYwE+o1nHfl4HRKXl8QVpDi8ZwxzAkri/Le7RwkwPnz18upJt3p6vqm
 L7rfj/6jp4nDgay65zkkZ+C9XmOaKAPpnBnXm6UvNPxA3v/08u3lJ/thrDGta82HFYvp
 OljA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798474139; x=1799078939;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=xEEqHTQjxwyfr6BvTBa2vDU257zYqpmoyGH4LBonM30=;
 b=WqKvAqb1KwHyuokJ5kSYWfFb0kuysoxZuOmIj8dYM4ljOhT1p+nZWEufg00FCvehoN
 SFJVoIr7ci3tT8VIyGreXaZRMpbbPDa/zlkNX38AeuiBOLNFhRo1f/FZVKwoE9afKTaK
 2RqahAkSyFuWNwU55twhwV9vyvA9+RngOepX8b9gn6aHcokbPw1eC3+ApT+tR+5NzTHj
 kkspmHmZFa2TBr+sKFUZbwEg0dVu116+trBrR/8VQG1DiKleWh9IMCk6AdaJCt0QkkEt
 DWeJqFbVPPExu/aGLLc+E2mm61mWuhcboGJnq6kmuatriAvSJOGu3hDh1VpmG4UOSFzL
 p/DQ==
X-Gm-Message-State: AB4q+uGJk2zIty8dGf2Fx5EtlPK2ygBBbQVriY9+yjTiDNvSu69hL34t
 ed0UOz3XUqVnn6Tw5DqOrTBKaW1uDyVEsTQPN2k4kAYIa/OQS5xGi8JxJygpfaaXjEpIIpHRW6i
 EpC4MSYzT1xy+z9qwEQEBmABxUdUJWJOeXzf5MjAzEXmnnHWrPqoFSnT3Jg6lBH3mmjfSYrpC0B
 bKAl3vMQ==
X-Gm-Gg: AZFdTZfSNgV8cID1szZoAAvSVbfT0TmxBYMfdl1uMUmj/vnOlaAGqkOltNJTNrw+PeU
 pWryxk5DuU3h2+b8E+SI5Zaf0ynyJ6iHpNVnKXgu1IVyiurbk6oiYkeEN12gvXSjuTJ3PLXNGpN
 rg1oOD8ag9NHHHtqACrxhPVtaw/SXYjZc7LdLfZ0mnfTM6hNChw40l2kqMvMQIuORNzAADUbQ44
 J5tgKgpW9V7OCOvFYqnQYAha0COOJqilQEAdFpJ5V2T5GRQuXkeZvcnBSbVCW6ZkpDXBiAIfq50
 Rn/wxWOpbaEiRVNHFXP9BNRg3KVblbxhByj9mMGMQ8SFJd9gbEF/cbRR28akQr6G4PL7Gzrb27w
 57JhV05Y1UJEhBMuFvuxEd/MGmgLUot947U2rVcCn16Q3BvZ7XTOeWc9+ltgL6G3IdiGhRY1f/K
 QutLRVUwxvJLR+m9qD12e2B0y37mxas3Xj/QD0Tc/yBaOwEdaJlOzKPPGT/30/rSQd7XJg2XE1u
 6gj7OmvhvAjFArAXJdaMDF7bx7rFKjn/v/qUjcIHonYRyei7Dl09vZnIgyV+LGLRu1XLRbyVtzg
 QWiOXCMrxeItv1Y3Ty/MZEt87HTgFvCquKgp0HDguMZCQ8w62YVzn0zbu0Qw+awaIhD+PxmN81c
 /JoDBxC64Vre0WjUX6l7Lx69qm1TNabgHs/Um2luyAtwZE1XF7hPhJ6mwfKzJECL1DelEGudvsN
 wG/QI7jjeai2QLqUObc6NWsraIrW2BGhTxVnUTl3xFXMQN+gsa5+6ncwvvbos=
X-Received: by 2002:a05:6000:1a85:b0:4f1:5c5e:487c with SMTP id
 ffacd0b85a97d-4f15c5e4aacmr13116147f8f.9.1798474139503; 
 Mon, 28 Dec 2026 08:08:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef405b942dsm64824606f8f.20.2026.12.28.08.08.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 08:08:59 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 16:08:58 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
X-Gerrit-Change-Number: 2497
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2497?usp=email>
X-Gerrit-Commit: a2b4b21c210e0b62858d334a95d25774f55e0f06
X-Gerrit-Comment-Date: Mon, 28 Dec 2026 16:08:58 +0000
In-Reply-To: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MzI0NDI2MDAwLkkxYzJlMmE5Y2ZlMTNhZTdiMzJkMWVkMjdhNWZhYWQwMGU2MDM0NWZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <15ed5ca26fb8bc22de81ab6600eade230ed38d2b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiDHW-000000005cm-0eSy
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ACC: ensure that
 base64 encoded ACC do not contain special characeters
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6896527607985193901=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6896527607985193901==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ipL3CqiCWZY="; charset=UTF-8

--ipL3CqiCWZY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

R=C4=83zvan Cojocaru=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2497?usp=3Demail )

Change subject: ACC: ensure th=
at base64 encoded ACC do not contain special characeters
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2

(2=
 comments)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/249=
7/comment/9bce946e_f1edb210?usp=3Demail :
PS2, Line 7: ACC: ensure that bas=
e64 encoded ACC do not contain special characeters
Typo: "characeters"


ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497/comment/6edaaf67_c28d3a47?usp=
=3Demail :
PS2, Line 10: we should not pass anything that might end up brea=
k the management
Typo: "might end up breaking"



-- 
To view, visit https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail
To unsubscribe, or fo=
r help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Bra=
nch: master
Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
Ger=
rit-Change-Number: 2497
Gerrit-PatchSet: 2
Gerrit-Owner: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comme=
nt-Date: Mon, 28 Dec 2026 16:08:58 +0000
Gerrit-HasComments: Yes
Gerrit-Has=
-Labels: Yes

--ipL3CqiCWZY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru has post=
ed comments on this change by Arne Schwabe=2E</p><p>Patch set 2:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail">View Change</a></p><p>=
2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"mar=
gin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"list-style: none; p=
adding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margi=
n-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497/=
comment/9bce946e_f1edb210?usp=3Demail">Patch Set #2, Line 7:</a> <code styl=
e=3D"font-family:monospace,monospace">ACC: ensure that base64 encoded ACC d=
o not contain special characeters</code></p><p class=3D"blocks" style=3D"wh=
ite-space: pre-wrap; word-wrap: break-word;">Typo: &quot;characeters&quot;<=
/p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bo=
ttom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497/comm=
ent/6edaaf67_c28d3a47?usp=3Demail">Patch Set #2, Line 10:</a> <code style=
=3D"font-family:monospace,monospace">we should not pass anything that might=
 end up break the management</code></p><p class=3D"blocks" style=3D"white-s=
pace: pre-wrap; word-wrap: break-word;">Typo: &quot;might end up breaking&q=
uot;</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2497?usp=3Demail">change 2497</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1e=
d27a5faad00e60345fd </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2497 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Mon, 28 Dec 2026 16:08:58 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Lab=
els: Yes </div>

</body></html>
--ipL3CqiCWZY=--


--===============6896527607985193901==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6896527607985193901==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6896527607985193901==--

