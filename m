Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3463E606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 16:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XDGONRAc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MrWEieWw;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PBGfvjss;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Qph3zDDQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HqJ/qgDzhVSIVXpO1RgsGVThqv4DgohDf5K5ZOvfQ0Y=; b=XDGONRAcasTJ4zN+3gb4DfNGS1
	ln3h7vghEwFzoDDHPik9tfKhmNGeK6ePB2QQS+iL26wqJ792/JVbbJ7qn9UAE8Hz934z/jJw+8yoZ
	GYgu3f1MuH1OntYmMMZhViuKVSW6mcdTFhfAk5a7fRq1aoGJQp/czstSkOCBIhvgAqr8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXhzU-000000005M5-2cBi;
	Sun, 29 Nov 2026 16:43:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXhzT-000000005Ly-1ev1
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:43:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZCiyTjox8t8he4t1Y8wYRJtiIK06y822g3SM59QFGn4=; b=MrWEieWwCIWHsuDecXFVRfWw35
 U9BpLGvXgx9IfR0ATNe7jfHkGZ/gB3mU2hKCpw443j5L4AW6O97sS62oqqHFRo9rmCtvHjhqEMXUB
 GAikaGsCUaY7CYlv6fcf0kSgv7UMOfiVYgnEYQwCJn54nEIMx+jIjxaydN27P5fF4lPI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZCiyTjox8t8he4t1Y8wYRJtiIK06y822g3SM59QFGn4=; b=PBGfvjsszKCtrKI+Xho+fUdGeb
 mYB4DfqOakZ24V9aTq9OWR/GAbjonacWhGV8pqKGkIlC0R94ulZkbDDaJZOLFD2WolnWiTBECaHcv
 ZBGm3XvfEzxLKSdk3bbRFApet9IXid2iroM8GFvygkJQoPH2MvLh+VvJUy9TRgyyns1I=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXhzS-0000000043q-1UXf for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:43:03 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so77889095e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 08:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795970576; x=1796575376; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZCiyTjox8t8he4t1Y8wYRJtiIK06y822g3SM59QFGn4=;
 b=Qph3zDDQhPCxheqvi/ahlpvoMGfCTZtfEBtVORk5LzlVGvQSv0jyu1Bw/nRSACzX8Q
 j3ip7k+ep8rfaTa5RNdgzFElYcH1A1EyS/8pPrCgNVemS7HprGygJhjzDglkVOr+gaIK
 ivRmVI79StbuGllTZyVg4mDymMyBHMGXx50CgzQ+6NiQduOi5dJMCAIacJAiO+M4sNMa
 vuXqRPgW9io8rSmut60z+LES6ue+MU7LgJDqSL3o3UBqRLrxNqS6bur152BqrmyfskSH
 JUsyiVPwt5RBALeeWfEyuXzkKQRWggHGS/DysZm2TRy4/6K1+a+E6RGbw5lSXDxypsKY
 vOOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795970576; x=1796575376;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ZCiyTjox8t8he4t1Y8wYRJtiIK06y822g3SM59QFGn4=;
 b=QGwFplhE5oTVQTfdDrsAqN3ArxEU4t0tjBCu/P67u6BkLGHI++lcYIlzjIPnoRTzO+
 LzDVRZxof63TsnELewy4xYCWSs9sGaty3OmNGbWnO427T8WssLCdNjDgRupNS1nueOVg
 uNgxNs4KW+LBGC+nmcV5+9Pq/B4pbvFnpc+jvlkcQhpcAstxm+Amxztw5FNleYBdZVF9
 rW6ff0IbRdDzesiMN3HviWNbexhf+HZGPOl4ssU2G7Jh5GgsBTy3nWOEAjb++0iAzqmi
 +7zNfB0fgcoXM50/tSan+FxWd2no+KWZhP4WVMKRVI+Fqn+Zu2E4obNYyYUoOtnMQOfg
 ThDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFPMGSpg5AgIlzfCcJWEIzqN0ZDxARNqTvJ2TsosJ2bwaJBcY1QHtmhxLYqBYr7V13qKLEwDuaA4VVwscId@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9MMR1Ii8v2Fk8tzPAwxIszQivQBJGTPqYHN1tufQi4AdiU3Ahs
 9pFS2O9kngvdtuv16RJ/F9mqWP11IomLEdH1ieHkp47qojlDUgKz+rJVs2r0ACf7Q35/XmjrxVG
 NGKYLZCLOb+pKilo5kBQozLl9r6UOLuCArZ2iFv9vXvNiSjvHIOhCNcW6mk+4N82yuyOy
X-Gm-Gg: AZFdTZeY7DToG9U6HsitUG/c27ni3QBOVpG/u9kef34cxcfAxVdzxLMkGBoj1Xmul/D
 ivfrNWJiZHR/ot2UZSTRw9ePMBc0rdK976ZBEqtto/9AcuNL/QNoDucyGRTSNn0jMpmpSvzFmEI
 KuRve0SrF8KM9jmX6Qpg30nX4wKycm5zpaBrM8m/x38lznyHTR3UjtyJV18fujdPDMUv+60yqQJ
 nJcSkd8u3QA9YPXayxRVA5ycmDMFao9arAtVygf/D8ZjHr6d4CNU5IcA41FlTTouZxKhAvgJWLa
 VYTrqWC1zNCSpQasaAWllKcK10GDtM3QGIvgMdGegoMgHXkt1XOdu+zLgCjNUGdjvetreJK0o2E
 u+feNy3y4eBzYWCkAxAXtSw6RgCHBNBI2JKrt92ShwePLtm5sRovtG+7bKqTzW4cF+HCIr4Lo9r
 7YwoIndMmIE4GARAY4mrKiNVqSSb0jgp3TU9mdC+WW/vyXjkfOrKgD5PQ1Z9TRzmdeAT7rhP98X
 kwHHUe8vJ9XVHyMrxpqC+7+9+fx9mWms5RI+mDD7mxRGjw0JzujB3vluJ8bgKQuivlDqXkXF5zw
 FfxgluIVUOHU3x0ZKtS1YaFKn6c78+jK3K/CeF3scWEK7fD6SFhv4tC7VmfQs8cJ/t2IrjBgiZa
 3J0bICcrrM9S53x6SW/jncgxpNLtMAGqC/heplaLM4qwdCBqmmYZKdWdxcJGevALd227rxDShAS
 xmXnr8CBmjEyjJXw0=
X-Received: by 2002:a05:600c:a088:b0:4a2:1a:a120 with SMTP id
 5b1f17b1804b1-4bb8880ac02mr586183765e9.6.1795970575558; 
 Sun, 29 Nov 2026 08:42:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b09bsm1552336685e9.4.2026.11.29.08.42.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 08:42:55 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 16:42:54 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12
X-Gerrit-Change-Number: 2366
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2366?usp=email>
X-Gerrit-Commit: a56b1faaa8c0ab7c4c54c36cb82e5aec850cb0d3
X-Gerrit-Comment-Date: Sun, 29 Nov 2026 16:42:54 +0000
In-Reply-To: <gerrit.1795961159000.I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12@gerrit.openvpn.net>
References: <gerrit.1795961159000.I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYxMTU5MDAwLkk2YWY5YjI3YjVmZDQ3YWFmNGEwOTk4MjMxMThiZDRkMWJlOWRmZDEyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fc02909dc852a3728a93a85cc309becbaa4f0854-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXhzS-0000000043q-1UXf
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Remove the no-op
 VALGRIND_MAKE_READABLE() macro
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8665946545407165173=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8665946545407165173==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ZMRP+77ytEQ="; charset=UTF-8

--ZMRP+77ytEQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=3Demail )

Change=
 subject: Remove the no-op VALGRIND_MAKE_READABLE() macro
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2
=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I6af9b27b5fd47aaf4=
a099823118bd4d1be9dfd12
Gerrit-Change-Number: 2366
Gerrit-PatchSet: 2
Gerri=
t-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@g=
reenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefo=
rge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
G=
errit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-D=
ate: Sun, 29 Nov 2026 16:42:54 +0000
Gerrit-HasComments: No
Gerrit-Has-Labe=
ls: Yes

--ZMRP+77ytEQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 2:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=3Demail">=
View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2366?usp=
=3Demail">change 2366</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2366?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I6af9b27b5fd47aaf4a099823118bd4d1be9dfd12 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2366 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Sun, 29 Nov 2026 16:42:54 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--ZMRP+77ytEQ=--


--===============8665946545407165173==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8665946545407165173==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8665946545407165173==--

