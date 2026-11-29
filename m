Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9011D606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 14:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=khj55DeL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=joe5sl5Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=A8vAIYEU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WBxR5s5e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=ThaLd7j9635lkjqdDOPIlH1aAO68Hqw+76V18udiscs=; b=khj55DeLQNN4JWt3PWQBvLNeXD
	UTGlmqguLR/3l3xABsTWig1PoL+COQN+aXwDre8qCudeylnOZkrPmvV9Bt2ymMI8/mnsANl6hCjvi
	/Z0FNz9mFkNV2cfr18r0e9iEKqRczweosyjR0vn6HtNCro5N6K45V3ZAQkoqM2GlLNOU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXffM-000000004LB-2V5I;
	Sun, 29 Nov 2026 14:14:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXffL-000000004Kz-1Di7
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 14:14:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cBuLI+XZO2LRMNBwWKa1NZw5LDk2XkQlpiaoCmObQpU=; b=joe5sl5Q9/Cr2Pqk8GkMVCEKun
 NgG9s9wl7z7L/AZJAV5dZ7AfBLddhg4A5Jm5FiZ4JDnS7N/b6tTDQsywEAjrCpySRrc9e61KhBuZ5
 JVfBowNr3P4fdcc6OyJGMiOW1oNGq7ss1grB3FUrJmjILpsB0OwckaM6n1GCNxLM/l8w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cBuLI+XZO2LRMNBwWKa1NZw5LDk2XkQlpiaoCmObQpU=; b=A8vAIYEU1YqRNhUbQh4+ppStHD
 Xhvn6dOHAr28+H6fl/YfIDUHdmGFzkdvPDgNBWVjCnpW8R5uc8r08WCMPVF3mmNv6ax8mnKyN/aU1
 E8afag/iDRjGbaDJ20eMCoqSNXwrBPZhicaeaoicAA5Ny+fnEYh3gEpM0BCaZG2D3VHs=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXffI-0000000005q-3F6r for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 14:14:07 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso118398415e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 06:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795961638; x=1796566438; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cBuLI+XZO2LRMNBwWKa1NZw5LDk2XkQlpiaoCmObQpU=;
 b=WBxR5s5e8M/r+YoOizse7JnelaJea+2qwayzeOpgCD8vn0D0nxdfFLQwLlAZQCIi0h
 HbnZ27qSPgcX3SGEPmtOp4JlIlSxzNRO+IoO29y2dYA9NR5QqfsxpCd4A3gcXWRbfuFz
 BP5PdtFmcgojXqKgCen3Lje4grMW8SQkAEihzDsX2+/EDNGaGu45ko5Bd/Ifqq6Oy8oB
 Yv6adyqnExIcjPu9Jyp+B2ygPrCRAJGbNIGdEydVIEbQrQmbCtRn2OGKQ8EJrX0i/B3x
 1MK8hHQI0oMqfh9WWasiJPufFRzcsadGxIYYM5EQAfDHHDBF/bql/cn/SuOgu/Pr4G/7
 qV6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795961638; x=1796566438;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cBuLI+XZO2LRMNBwWKa1NZw5LDk2XkQlpiaoCmObQpU=;
 b=wzm4a0SxMo4FWOZJcHBd3I5KbH0ewxpTMPYTZsl7uggDO+/HmwPyUUDnrzWCaFiVqT
 7GRjdjiI/kBVsD1xCxAJ1n+x/lMJitf1+ae4LD27ozI+Htu8Q/kjquaund0jAJcfKodX
 yWmC1JVDP1VV91WxBXPErvkhJlmZHC/f84N+Ul7gIUno0kHdUag2sgJechm9dN+ZYcAX
 EtI5oqgY4Sl7XH8GJ3pCjxqR9oKIi/hHsj5BPptsHwyHUVMpqcTGdT+30cyF0kjOctGB
 Eizug1VZVpfs5dIUoxhFsyq1bpeoIjcNXbNin8WcA4+Pa8dxlEC8qWKWy8/c7rc+tszO
 1w0A==
X-Gm-Message-State: APuU4Z8R2U5EZHjrJOHiboSWYhQoX3eDjKZKJBlzDJZ8993wJ5iSSej+
 a+MtzDqMVCPS+TZCsiPn7KzCD/MdIrCoin1+k7obn+CnYceukQpjdg/Sb2jMoyM0Nfc6q8UpByH
 zR6Ao65KlU4p57hLpQaOW54XAXwpeTjymijwRtNuPJSAg/lk5szmJoiTLJeVKHLxjBdCKxFhchy
 vYeOsJvQ==
X-Gm-Gg: AZFdTZcswztoHYmhpSfCb9EEttJMb2/WorTagOM0w+yKeCtcifqbGwEd61XU2F74qE5
 lwTitF9ietFV/RS+xnqDpZcMpVTScDZT/wTFSem7fiWA8/c2KOtIfZeSawwfg6igXGhzIVOpigR
 jBy6g50ZJFc1Js4DcMN4AEIysFir14RGGXid5obkfaBnDBAZfNxW2MMY9mX1sGq7AXa8YXJPj+G
 jxufL+Iin9xixdjKFMv8WtQsZHLQyiMh2R2LmuAXXvPM8RrsAun2b3fsm2789MlY42ryBW0YH6a
 cxdiXJfrQLqtZuUx/qM1OAkYTGhWYJjnfUVHTtCXS0fb8bm4sG0y+cO2+ZYYXC0ndF2kkNBjNq4
 guvcs5hJ4zTxIfCodY10tekhOuaIO4kZxulvZmg12FFaSCxv2BwOx9SJ+t12ku6uyGofc1CIWrU
 VpUE0GYA7AGw8E7SZuHtS563NvkmSjmGnEr8QR9WqJSYg1iOSNM+sqHU3N21c76e+5sSkZOBf0F
 fUB+ZpwPhd+RL8QqtiW5Bzd/A0poqbxD+pSUQpJd67OxKG9IrggRE0dSHuZuEZrE2FRjvf2uS8c
 DDc9IHdaCeHaMbSJenpMPbuKKgWq0FKjGugCpaO2c+h3ZuvYGgoS2qu7zi4/67dlqZLPsshPotj
 M1KA+FgeD8MZiuiMVBLNWetceLV26Qq+ZxukQjvrh5y3XXcwUEzWATqlt0VS+jEIF/AZdataVJz
 rRdfKud938CSwiFcw=
X-Received: by 2002:a05:600c:4584:b0:4bb:5de1:e90f with SMTP id
 5b1f17b1804b1-4bb88819bcdmr617865145e9.31.1795961637968; 
 Sun, 29 Nov 2026 06:13:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b39b6sm791649885e9.12.2026.11.29.06.13.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 06:13:57 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 14:13:57 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia3af4a38709c47bf2d4e96ad545f14902c252ea5
X-Gerrit-Change-Number: 2367
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2367?usp=email>
X-Gerrit-Commit: 73372e42e6f8f90ffb8068dfbf1040568e07c569
References: <gerrit.1795961635000.Ia3af4a38709c47bf2d4e96ad545f14902c252ea5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYxNjM1MDAwLklhM2FmNGEzODcwOWM0N2JmMmQ0ZTk2YWQ1NDVmMTQ5MDJjMjUyZWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <52b41c2f2592d1fff78fd1636f74e688053900dc-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXffI-0000000005q-3F6r
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: dco_linux: drop
 unused declarations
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
Content-Type: multipart/mixed; boundary="===============6039620356261687877=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6039620356261687877==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ES+ZR0Uz5E0="; charset=UTF-8

--ES+ZR0Uz5E0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2367?usp=3Demail

to review the following change=2E
=


Change subject: dco_linux: drop unused declarations
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

dco_linux: drop unused declaration=
s

dco_check_key_ctx() was declared in commit e34437c2 ("dco: introduce
low=
-level code for handling ovpn-dco in the Linux kernel") but never
defined=
=2E The ovpn_nl_cb typedef lost its last user in commit f353b710
("dco_linu=
x: fix async message reception")=2E

Change-Id: Ia3af4a38709c47bf2d4e96ad54=
5f14902c252ea5
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M=
 src/openvpn/dco_linux=2Ec
1 file changed, 0 insertions(+), 4 deletions(-)
=



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/67/23=
67/1

diff --git a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec
in=
dex 3a55b6e=2E=2Ee62308d 100644
--- a/src/openvpn/dco_linux=2Ec
+++ b/src/o=
penvpn/dco_linux=2Ec
@@ -57,10 +57,6 @@
 
 static int ovpn_get_mcast_id(dco=
_context_t *dco);
 
-void dco_check_key_ctx(const struct key_ctx_bi *key);
=
-
-typedef int (*ovpn_nl_cb)(struct nl_msg *msg, void *arg);
-
 /**
  * @br=
ief resolves the netlink ID for ovpn-dco
  *

-- 
To view, visit https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2367?usp=3Demail
To unsubscribe, or for he=
lp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Bran=
ch: master
Gerrit-Change-Id: Ia3af4a38709c47bf2d4e96ad545f14902c252ea5
Gerr=
it-Change-Number: 2367
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocar=
u <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--ES+ZR0Uz5E0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">dco_linux: drop unused declarations<br><br>dco_check_ke=
y_ctx() was declared in commit e34437c2 (&quot;dco: introduce<br>low-level =
code for handling ovpn-dco in the Linux kernel&quot;) but never<br>defined=
=2E The ovpn_nl_cb typedef lost its last user in commit f353b710<br>(&quot;=
dco_linux: fix async message reception&quot;)=2E<br><br>Change-Id: Ia3af4a3=
8709c47bf2d4e96ad545f14902c252ea5<br>Signed-off-by: Razvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/dco_linux=2Ec<br>1 file chan=
ged, 0 insertions(+), 4 deletions(-)<br><br></pre><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ss=
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/67/2367/1</pre><pre s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>dif=
f --git a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec</span><br><=
span>index 3a55b6e=2E=2Ee62308d 100644</span><br><span>--- a/src/openvpn/dc=
o_linux=2Ec</span><br><span>+++ b/src/openvpn/dco_linux=2Ec</span><br><span=
>@@ -57,10 +57,6 @@</span><br><span> </span><br><span> static int ovpn_get_=
mcast_id(dco_context_t *dco);</span><br><span> </span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-void dco_check_key_ctx(const struct key_ctx_bi *k=
ey);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-typedef int (*ovpn_nl_cb)(struct nl_ms=
g *msg, void *arg);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span> /**</span><br><span>  * @brief resolves the netlink ID for =
ovpn-dco</span><br><span>  *</span><br></pre><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367?usp=3Demail">change 2367</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia3a=
f4a38709c47bf2d4e96ad545f14902c252ea5 </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2367 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocar=
u &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--ES+ZR0Uz5E0=--


--===============6039620356261687877==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6039620356261687877==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6039620356261687877==--

