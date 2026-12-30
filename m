Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69382606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gFDms9WP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CmGA+igT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=A2meco1R;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EfBoFVrB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HNYzgN3s66ZpL4EQYAeuprJ+r2u2HT4J/L/VdBfjXyE=; b=gFDms9WPl4cblToJ+wPJY1d/U4
	XBVZwTV/xEYwSEMwUnFQXK3SrB+eHHN0Eg5Hs0ZTKGgdCT8GpWOiN5RvburWgJYE0Lvj1gN3UdXW0
	3qND0WFLxieYerbwKdoTj00dVCG9w5+I3rfcyJ//oCln9yiYucMg1EoOCwhbhYqcgbpU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiumy-000000000FS-3sRu;
	Wed, 30 Dec 2026 14:36:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiumx-000000000FC-19l4
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 14:36:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8NYzvjhbA6f1KJq3UvHPbFoUTmAtqGzOAVFxtgXaULc=; b=CmGA+igTA/xiExrQmfTTAKkI6w
 4r711u3sG/yWE/3dq/abNBdn1LbizyNkyVvixX8MLJk6aLvCChTIi7EHyO3JWAB0+3MrLM9r71/QM
 cBd/nDGbjNLj/dpsvO4xxGcQp+W/uhhTkoJzx1EX4siI8/7rtNEGNj4keyAeXCTxDVvo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8NYzvjhbA6f1KJq3UvHPbFoUTmAtqGzOAVFxtgXaULc=; b=A2meco1RlGg+zSJPEQLcD2Xcq5
 qAqlkxmTa3W9jL9ieN/C/MmWGRahmM/KQa6kgfH8+7AvHIVlywnCyPcR1Uc7a3NPhMidNdUHyIDcI
 AMlw2F6In7AYaXNRT+TdBWmc/cUIAjA3U6Z/wKBFPLlIYT/JZr8zgkBeX+sHgBhr3KP4=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiumv-000000004JJ-1K65 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 14:36:27 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4f15e363f36so3462902f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 06:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798641379; x=1799246179; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8NYzvjhbA6f1KJq3UvHPbFoUTmAtqGzOAVFxtgXaULc=;
 b=EfBoFVrB6a7a6JTLDgTCcTYkIQv8aVqn1emlGi/g+IoH/jpvyP8tKK8fjUHl0ueIYH
 GhCQpFe68QQZYdRs60rtYFqAnNv8Z2Ho0P76ZUOEEnJ/aBARuOKd1w7TOXmZ/1naPEWI
 RDAKPaVBwW3yLQZCfYJdGL/Sr1gDLWaHIGStuAq2gWBkje55f+A9eB7uyOOh827N976G
 DxaQ6MeElFTq/MyJ78EJXJjR7al3GT1t9R6/ZosR4v0vEXaDbkbjpllbmR4Qm+OK14Ql
 YxoKoYVEPu2X2o7rNa/vLp0pUOeWzHUIYXnlLaNFOU5w6dTpW9ZBMqVMkMq/iz1mxdjI
 kGhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798641379; x=1799246179;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8NYzvjhbA6f1KJq3UvHPbFoUTmAtqGzOAVFxtgXaULc=;
 b=tCqgFP6qrhmRINgxt0848SYHc/v2bqLhdxUj5WDZle6Ns0qke3S1sFA6WFOZSIod++
 /ow7qgJGg1MgOSVW+3ejjyENUw556/CgdSHUFHX0/Lt04cm4lVJzjXX9LeDaM7rOy+NU
 q/V/H+XJ3W1XXNCIu4Q0/GE8Lt3Bo2HtWDMqf1WwFjNyVfFK+XKWS1TZ2HXSWQWUmqBV
 kqGpA2/852YwPI0+2e2sD36QJ2qvtEz0m6V7UwFnc7zr+sr9GFY9AK2mvhgOmw9UV3rU
 jbLT8MfaIzSMovy4rx0jynFDTVwe8ejScLclHm3R4ceEJgqFmj2hCWTEX+b1rbSbTi+L
 1c2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGMwDZ/FvqT5NPbHXzXUJJcxAK6v1Rixz5V1wMs3ULzGfF/l8qee2RMN1bHK73UT/2lZoxMTuqy6qn9/IM2@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHCAByWNWybQlszTuhbenDCHBggJWJMe44jxioI1QoUGlFtwa21
 FNEl7YqBfBB9qIWR2vonyKDd38IPRTF9cFot5F9qegv5T+wxSt/qZzEnet5RHg/mQieDbJw3MJ0
 tJDRmYH+2K0k7wP1rZfDiZZdDnFfSPcoEbu6b2wYWtlc2UhVojzxg4N9R4phgrcEnG23NOt8wHk
 IIZxVlSw==
X-Gm-Gg: AZFdTZdpvsdjYO7E4NEYGYNNBnunRDTUBW4ZuAE7Xsgl5atwC4VbJYVIgYuHpoF3hsT
 sit+EW2qy9/pNR0PJdY3XqDL7bprSlhDuv9qy3dJXoKV4hvV4q4RpTdhCp5P/ZafxK+mup7vBkJ
 EQDNPMhKGs8aavxcMPrs7NsriWRLjV6JbPQ39owmm08Wn5sfqDFiraAwpvdss/XebmmHzIi2Orm
 RBvZZIhxD3YWyjvmhpqlXpDvd8S5OzdQI3bIS7sGGHltaJJR+FLtXPIskixErCDxrokngIHsgJ0
 ROpevU/4ijEeffC7yOf18h5U1tBjSAm5mM/nr+/lUfWmWSjaYAp9YE0NIwlX6CWrtzmR4CvzVV/
 C+O4viX+7b8Or0CsKWR0X7kV+UOOFEv2c0iTgz+T5++sESKODrWrGqhJa+gGtSJlLKiTXqz/h+h
 pznkHdjRKNREc5FEq6P5jIGB17dZ/jXDZXRRCgo7SwMPekEqcMVOLOSj9K41Pwx/U/e5vsGNt0A
 58zvpLERBsGC2olYshL0DmHKWvpIwQoJckGcmcQLAYtcpT5ccPbUjhZQnjCOwyUu8nX5U/GyLGQ
 +4/bQTxEgzEJfKGCR7/XjpoySLYM9/t+eRvf76l/+g0FR8DsueD58hNDNYmKoyyFgzZ99lQemus
 fB1d01gW/mZbOcvoSzsJNW/z6mfiT6525i9++Ppt3Mb4zikAUXsU5cnnBPoA8vQ0MpBKpv6B5Ki
 XFnWjACBYUGNpG8YBg1CDXGHdtiCuasK+klO588w==
X-Received: by 2002:a5d:5c81:0:b0:4f1:4989:6eee with SMTP id
 ffacd0b85a97d-4f14989721emr31382179f8f.36.1798641378593; 
 Wed, 30 Dec 2026 06:36:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm46724441f8f.39.2026.12.30.06.36.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 06:36:18 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 14:36:17 +0000
To: Steffan Karger <steffan@karger.me>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
X-Gerrit-Change-Number: 2513
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2513?usp=email>
X-Gerrit-Commit: ae607426be58f59edcceced01f8c9950a1e66d28
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 14:36:17 +0000
In-Reply-To: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
References: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjM5NjA1MDAwLkljYTdiZjZiMDYxNDVhMmZiOTQ0YWU2ZWI0MDc0MTYxMWQ2MGUyZmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d7bbe1ba30d6a093e7fe9425d98f68579c53d2f2-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiumv-000000004JJ-1K65
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Add a security
 policy and threat model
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1067808520584558469=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1067808520584558469==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FO/G5WwJl1U="; charset=UTF-8

--FO/G5WwJl1U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

Gert=
 Doering has posted comments on this change by Steffan Karger=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail )

Change subject: Add =
a security policy and threat model
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+1

(1 comment)

Patchset:
=

PS1: 
I like this very much=2E  I'm sure we can find things to improve, bu=
t reading through it nothing screamed "THIS WON'T WORK" at me=2E



-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40=
741611d60e2ffb
Gerrit-Change-Number: 2513
Gerrit-PatchSet: 1
Gerrit-Owner: =
Steffan Karger <steffan@karger=2Eme>
Gerrit-Reviewer: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit=
-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 30 Dec 2026 14:=
36:17 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--FO/G5WwJl1U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>Gert Doering =
has posted comments on this change by Steffan Karger=2E</p><p>Patch set 1:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +1</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail">View Chang=
e</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: no=
ne; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"=
margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2513?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"bloc=
ks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I like this ver=
y much=2E  I&#39;m sure we can find things to improve, but reading through =
it nothing screamed &quot;THIS WON&#39;T WORK&quot; at me=2E</p></li></ul><=
/li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2513?usp=3Demail">change 2513</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2513?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2513 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@k=
arger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Comment-Date: Wed, 30 Dec 2026 14:36:17 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--FO/G5WwJl1U=--


--===============1067808520584558469==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1067808520584558469==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1067808520584558469==--

