Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77B4606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 07:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nG+thOG0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UY+cTmvQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ibuT8/Qy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QtaQTmrZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WPxsjKX0hYkp/yoCsqk0HHRnaR55DAxDjaPvn7y8E4w=; b=nG+thOG0KTZvGt0PXbJzHGjrNB
	HpUfttPByPxvw+rDTRXtfNFDF2smwWFb2cpJdTB6B7Bb79+6uCjahIUN6RPxnVEquvA5YSsRe3E0s
	DIpaFQ901Ln/HfmTByvlWq4eELMnybdT8P9hy+dmcDCJmhIFiVftz7ob69Xf0Ce0Ky1w=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhMRE-000000000Oy-2OWs;
	Sat, 26 Dec 2026 07:43:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhMRA-000000000Oq-3dLL
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 07:43:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WqY6hvwhL3NVQilUqwICr5mgC5ZMucUBHP2OlL6r5kI=; b=UY+cTmvQfR5apX+4KgIco/R0CY
 oWzb/fbN/DO2BMgoETDjUoVSNFMA2E3ZkR/eTfXMPhuJNawGXPsNlJxvGifvmvYpUQWF5Vuq05zUe
 dxp9/IZYWmypwo6FReZ2sAbFb98rh0cNwYpweJJlcgpOWqsj53LtjK0+r88daEKwO7wY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WqY6hvwhL3NVQilUqwICr5mgC5ZMucUBHP2OlL6r5kI=; b=ibuT8/QyqSXgUmegutqx6hI+Sc
 ooQ2RptDM7mHmI8uJwmgc64PnvMaHivrBSKFBonGjAohb0RfiFI5GKtsWN5EbGZVkXY/tpjA4mTl/
 jMGxbFM8rv6fMOUbWEFjbMZXuc8tD+MnbYa/kDDlEh2cnLGYDFRU/kgUbVroiZytHoas=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhMR9-000000002BS-1id9 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 07:43:32 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so36401865e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 23:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798271005; x=1798875805; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WqY6hvwhL3NVQilUqwICr5mgC5ZMucUBHP2OlL6r5kI=;
 b=QtaQTmrZ4VUpk5truMcbtcemlnQCIgnW8Q6nT0n57vYBSFzt0U01IYThay4KGHdZ/K
 dJZS0u+pAWeKGfEmeh3Saah8rT26hB2Z3RPUKvQce9r5vxh8HBTitnJGGQTE4IGjL85o
 gBbyVrNNPFgzbA9vH1IFC1YnxkSCbGXUMl0D3iVLkA3zhUobN1AUSN8KPF3RFZdDvAQJ
 k8DCl9Yd+cG/e3BERJc9sU3rWcKziCToeLCPDLc4vKxmwaZe5f1TVpwxeOMUhZun5W+R
 XpG0pbrmNdi+HXMEVeuwr8TFLcIrea04zXF1rHk8DOsPF2YQSc/p+le88uuBYrbvdRXq
 THDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798271005; x=1798875805;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WqY6hvwhL3NVQilUqwICr5mgC5ZMucUBHP2OlL6r5kI=;
 b=DKnidM9EJCA2m3/lN3SLjP4x442RmJzN3Cn+NHpho5fDBOPp/Sv0F2e8mPv8x3tgBd
 p2fx4v/m5guv6VjA3msn1ucbIt6NXAWDwR8Shze5ODxBij7RpizRku3adzXyWpWbg4o2
 gN3GtTKh4wqjc7mluO/Mi2VQDP5ZXk8s6E8xU5f93JUA5PgebmhTpeLy7svGAf5h+wdu
 hzbUySaD5ZcJRT8SpKkrvNWJOe9BthoDuey7qdvDJao2R/c1clMKqiNwynzgJE96HTg5
 LAHNYtV4zHNIoOsyUBwyZAR/V+oHb6narxYsRF4S7T2oYfegEPJ//HiG1RIbsEMyOpHY
 yEEg==
X-Forwarded-Encrypted: i=1;
 AL+hErFtBh3CFNPEfEM73VxfS0Ej0I8dR6PtBBj3WKaZEPXZ3K3+IEqMvsliuZzLBFA0qIDZq1nx9Z52yNLIgr9I@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHLjhxJSIk1MQAqRhc+WzvmVO990xLQwufFFKOHgGqfaw8HWR05
 X6qRW/fclwWRL1OItJPQPjdIwRx6C1KwgGzCSdDsMOkDBhdax2btxoO5viVcv7+WQCza4KZhM9B
 0zUVBps9UY4xPc21BCz6uO2bLWxg8yMXqRAGKXNEO1kJ/E3x33AkVALFZTdR9Y1HyLnX7Wq8vlu
 a9myqnnQ==
X-Gm-Gg: AZFdTZfrLVF7TQT3JO1nRlt4NEWxrMWjpkIgaUW/DvANLxTlKenVdx16hiwNIJVlRLn
 QnWDpNG/mXKZi/SKOOPwy7apH9iQig5+dEPvatBW+06V4eI8krxX12MjziJ7yyPPiwfWh7CqDvV
 65VgKdKkwCW+WVdP10xeZzPX4Kdxe6V7L/tGGL3OBGjKWci/bamQs0rgP7KJX1FeUYIZzF9M3oO
 /X/vZFp6DHs+OoCnq21FRWfwXvx9uaix5bR7Cmdv4EamG2XBkj57WgTMQMzVsLgodCqOoDll7l9
 p79pW67o3d9NHowdecECf/HM2DtZd25cMEET6t3Dnqgw999G4pQyMg7lBjVLGCilWRljuf0Xy7x
 6Okg8p3mkVEgFwlAiE32DyfP6gPu6INR7uz/FP8RYOFiIEYEPVtLakvt8zaJti0hZlPnRJsPuw+
 T/0GLCvxx0cP5/NiprcFpoJ4ZjKFCkZwJIBnZml71uvQVzJotyBaNbui6ttWHBgY7CjERxoKL/A
 XO3lPCFNuk6KszSmrHH2GBI3bSMyyrxdfzlrw1TTjzq76RrIteE4gMD/Op2bLZRL9+RsfveiBeW
 osCVaHZ8zpJn0mHWDbos1jX/FDtqVqPHqDaPgjjQnv3YiE+tVSTXHkSTpRwVtzGac8h1hTikP45
 KBQRCyPFJeh64uI1OuZq2yFZ5Frj2Vt+CrycdRNjvwjxMoKuyWtTyBq1Cc+8Y4fzh2ldISP5Viw
 YWvIR9HkxNqNddUetiBvU613yrdWXDGFrlkCHRzxc=
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id
 5b1f17b1804b1-4bdcf80d0d7mr229264155e9.0.1798271004719; 
 Fri, 25 Dec 2026 23:43:24 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm533064145e9.4.2026.12.25.23.43.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 23:43:24 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 07:43:23 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 1a42ab9d9b90e32c2f658098083093577671f753
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 07:43:23 +0000
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <47d472faf419f32f0d4a239f6bf1791b888c7eec-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhMR9-000000002BS-1id9
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marek Zarychta \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: zarychtam@plan-b.pwste.edu.pl, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1972248156105983887=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1972248156105983887==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zzKf2gFH+8c="; charset=UTF-8

--zzKf2gFH+8c=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Marek =
Zarychta has posted comments on this change by Marek Zarychta=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail )

Change subject: Add =
--ifconfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Patch Set 4:

(1 comment)

Patchset:

PS4: 
Corrected usage mes=
sage=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
74?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I28d8c43c=
6c343df6778236e7285826f033f103c2
Gerrit-Change-Number: 2474
Gerrit-PatchSet=
: 4
Gerrit-Owner: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ger=
t Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Marek Zarychta <zarych=
tam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Com=
ment-Date: Sat, 26 Dec 2026 07:43:23 +0000
Gerrit-HasComments: Yes
Gerrit-H=
as-Labels: No

--zzKf2gFH+8c=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Marek Zarychta =
has posted comments on this change by Marek Zarychta=2E</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a><=
/p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; =
padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"marg=
in-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474=
?tab=3Dcomments&amp;usp=3Demail">Patch Set #4:</a> </p><p class=3D"blocks" =
style=3D"white-space: pre-wrap; word-wrap: break-word;">Corrected usage mes=
sage=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">change 2474</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I28d8c43c6c343df6778=
236e7285826f033f103c2 </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2474 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Marek Zarychta &lt;zarychtam@plan-b=
=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Marek Zarychta &lt;zaryc=
htam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Comment-Date: Sat, 26 Dec 2026 07:43:23 +0000 </div>
<div styl=
e=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:no=
ne"> Gerrit-Has-Labels: No </div>

</body></html>
--zzKf2gFH+8c=--


--===============1972248156105983887==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1972248156105983887==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1972248156105983887==--

