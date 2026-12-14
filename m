Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB0B606B0C4
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=R5ViXjL5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DPRhUVKj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VEKRFBY4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=W+iFaTZ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k6P+kFtV+dbOTA4RAMQ+zMuaSW3jC8yJUiU52tmeBtc=; b=R5ViXjL5CpOwD8g5mftMGSGzeO
	1rxanXdco5xzvY/WTxSSNmC+3Jo+G+Kb3N0OOqIKthZz0jTbVwe0Fmp66StY199csUCogrzVMuMd2
	QL2pl+jN1SsQiLSdSxTTXOkg6+IPwCTFf5kxtJHi4uLaOT4jAgBn+d1/rxMW8MW0B40Q=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd3wr-0000000018W-0M5Z;
	Mon, 14 Dec 2026 11:10:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd3wa-00000000131-1nNE
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:10:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kcQVI1g8OC1ZySzQdOozSPoSAASaTnwR5lIR9nCNjJQ=; b=DPRhUVKjpGETzQnZG0ISk5/G9i
 uXpu0SwFcF+IXXvk3x1PsMMrYTjwmRDBDGm5HGv3aLbYH+oqNDLoKhINA7gallcW5Iz/hgUgVm1Ou
 YnvD5ok9Sx7xWXTD5TJLgKxMoEtOWweWfKjzhPIxEmlvk53mkGlLSK5QMpsZ6wmkYb0w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kcQVI1g8OC1ZySzQdOozSPoSAASaTnwR5lIR9nCNjJQ=; b=VEKRFBY4RES+5wnuh+/K302deZ
 Cy6tlE1Vi6spk9hQ46E4+r2TnW7KSn89ELcj5vbWI/yWcpb+SThK6QqBXF3v9C9ICOhmv1yEK4SVE
 uFVPJuibHuHjIdDWmEjwi/1QENM6d0n9VYGsEwnOQvXG8fTmqGJSxAbKMHbh9q4z02vs=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd3wY-000000001bc-0QUl for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:10:11 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bc254f61cdso29153425e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 03:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797246603; x=1797851403; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kcQVI1g8OC1ZySzQdOozSPoSAASaTnwR5lIR9nCNjJQ=;
 b=W+iFaTZ6LZW2Hvk44GaxEoJJgX7Ge1CW0+JwTnGLfOa+ZVGsNDTfLzbl4+kcH6qN7x
 +x6vbirEmOEwv/q6Q4d1jD9YvgIymo+HHiVgHJHQPD8iXir6skUzON1g/lrJ1pTFOXJs
 aXcolXibR9BT07k8DpAo4TXGSj+uly5NHkMrLZNnfRSO0ioor25zt8NQFtTXL+H4y/cd
 XFWNzaaIRyGaNQaGvjF6xS77J47cQ2iog0oAgzHJ12RAmgh7VEcH1YTx3FUibEtcuYBg
 3BVXsz7kQWpLoLJOBsLNQ//3XqPvf0KPlC/9CHG3ggX0jQOCiAA46DNW+SRYGUjQzlQD
 4KBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246603; x=1797851403;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=kcQVI1g8OC1ZySzQdOozSPoSAASaTnwR5lIR9nCNjJQ=;
 b=FIdehe2tywvWpm/APEj9AyxuaI6r+AhVvAAE6TvY6gBvvB2xhkmsQUYwch2NfsTUuE
 w/MTuTBcIEm6jDn7tZoQUEy2W66n0Soimj/5XWKmvz4Ard+bolJJg8Wzhi22f6JCfW89
 otSQd5CYYAzaok/yMvhUXygE16nHitZYH46/89PjNw4HM0RGzUcZ/lH1w3st8W7dYgKa
 RJug0qwvaEVpe3CrS4NwbvWqmJRK62ojFICjOfiZph8fyUcX17fbYFcqt+OpcpiBVHI4
 3noDFtqKJpb3+gSkQ/ojKfXbA9dXd9rCkbPLDl/mP2/+Yt4rKx1ebIVpvav7HKiSpnnZ
 O8Xg==
X-Forwarded-Encrypted: i=1;
 AL+hErFmyni0z81hYGEzda7MZYH3g3vAuutNJxkJv/UCWc26X3cr/I0bAsS/IU2yfD6zDj53AHNRdFYn+6x51ckE@lists.sourceforge.net
X-Gm-Message-State: APuU4Z95IVvp+tfiHZ7dCc1sc3AQixftEpyjEuQ8w+MjbUhr6g3NWu8M
 47mTAdB6S7+Ifgut66bZK0nNFvRchPb5kKVH25mlapWYPlTx2zmUtTPw3hMmbnnty5lAdr8RJzA
 dJXUUHewzcX83XGKgcSL8HDXN6C7Na53sB+BkKblrVtDJrKFfusW+tE08yzUSQSacs3nh40b3h/
 FwuxP1yg==
X-Gm-Gg: AZFdTZdZ7dgALNytr2a5C+0av2h5Cw4C5kPJEDTxwxTM5yY/aP6q2zp9nD5OUJj4oID
 Fvneln6SSlhV+FmoO+ssw8LLqmSMRdHo4gIkGKwmaIjNHww07+pxZKEHid9ZT8+vR4RSNtILP5Z
 d26lCyPrNcjlImH0NHtwl+SuOH6UeN1lKO2GappAqWGXYr15jXQFqkDoKMEFduyNBBHg32cqy1k
 0/yoU0j9FI9EN416aRH8UsLvSz6QA55Ed/m86Ou3A/faOcRxHg6VqQuX78uqYM+sNVeqXlUAJBY
 n7PgIkOVgauPGCHrInx409h4EpFrJ5cD7ZX8Pe8WTzeaJzxz+/OFxPzpGblumOiNR5DB3jMegKC
 i9JDc7NJQAUwvoGu3MwMMs9zvDwjiFXCEGHHtBBSUIrFftHHgPCSVYgraLwO0XkVTrp4vsctAQn
 H8IPO8s+OUtTb5XgdAIjZhkr7NcGC8e+RWP87lb0lmpRVgsLkf4CnjcRHdnKu6FFc8X2Xzw39b/
 DKcrFzojcspe5RKYPizPhDUYS+0MkxPy0zFfLbnlFVrCJu9QK7DrVOTYCb/I+q8jgvnrNxrQLkF
 yfHg+ZUJYnmeURwBGz2EBHF32vo3vHW6ye10SOF2l8A2HSIxyz3aU1d/LMrNu2c8Tse6h03RLRJ
 vccnKcQC3apy3DwgNc4qkGyQd1iEUNYhM/yiT/un38PmZG6KAXs2SYb7sYeBDo5BdBWuWQPyHNY
 chRSI9iChdOuDSRPC2lwpnFLyjRwMZpObWaZGl0CJcV2V0D6qQRJJt/nUDQ6I=
X-Received: by 2002:a05:600c:468a:b0:4bc:1bc8:d17b with SMTP id
 5b1f17b1804b1-4bc34d8c542mr120426315e9.29.1797246603190; 
 Mon, 14 Dec 2026 03:10:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28b2dfe1sm194540335e9.4.2026.12.14.03.10.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:10:02 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 11:10:01 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78
X-Gerrit-Change-Number: 2427
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2427?usp=email>
X-Gerrit-Commit: bc3c6ed218a95a90553c8bb3203bcd3dc28f27a2
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 11:10:01 +0000
In-Reply-To: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
References: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQzODM3MDAwLkk5NGUzOGI2MmQyNDI5ZDBhMGE1OTZjZGFiMGU0MTlhZjg3MGQxZTc4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e2a6af9a84a6adfcd04bd03ef11cb5410b26e835-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd3wY-000000001bc-0QUl
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: probe: Initialize
 the TLV value buffer in probe_*_find()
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
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2067556388662068704=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2067556388662068704==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lodrMg5ck1w="; charset=UTF-8

--lodrMg5ck1w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Lev Stipakov=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3Demail )

Change subject=
: probe: Initialize the TLV value buffer in probe_*_find()
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2
=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I94e38b62d2429d0a0=
a596cdab0e419af870d1e78
Gerrit-Change-Number: 2427
Gerrit-PatchSet: 1
Gerri=
t-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec 2026 11:10=
:01 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--lodrMg5ck1w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by Lev Stipakov=2E</p><p>Patch set=
 1:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px;=
 padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3Demail">View Cha=
nge</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3Demail">=
change 2427</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/242=
7?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2427 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Sti=
pakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan =
Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipa=
kov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 11:10:01 +0000 </div>
<div st=
yle=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:n=
one"> Gerrit-Has-Labels: Yes </div>

</body></html>
--lodrMg5ck1w=--


--===============2067556388662068704==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2067556388662068704==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2067556388662068704==--

