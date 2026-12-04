Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D75A606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KK9e4sPT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CemUV8Ct;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OWYo7SId;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EEC2VNTH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Go/cD3BikpXVH7cIgMCUx+Q7wKDTmjBnN7z67Tgz88I=; b=KK9e4sPTUIJ50fm4savBMwWZtc
	WV5EzpwCDue8vX+gj3oGAsamW1IwJws74GH3LU63JtJSDjWPBRVG/KbMyIoiJsWIbaXyNNXZ9Mkkk
	CH6x0uiOjmd1SKOs8KfXpVPcxj4+c7scay2NCYZytmbSB5VAO7PPn2TuAMAvNhkhlbPE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZQ7H-000000005Ta-3soQ;
	Fri, 04 Dec 2026 10:02:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZQ7C-000000005RY-0rga
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:02:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uUV6C0gOZ8n74dFKgjxIYlvpWAg5VrzdNl1+H7xdGGQ=; b=CemUV8CtpsADgOybHmYrZ49xHd
 oYeOMkS8p+VLXhEckaqAn6+Bq2eywtHmXQXxaxVMyTQOE7e1haefE3IinUEZuM8r1YJcWlakgEj0e
 4H/DQnBGR7xQBHApSi0cz1zwG8kiTJ2v94X306szT0vxeSTVxv05v1AmQYtvBwTVe7Uw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uUV6C0gOZ8n74dFKgjxIYlvpWAg5VrzdNl1+H7xdGGQ=; b=OWYo7SIdpeHHX9/1jrZzaeVrWD
 /q3Ntwbf1fajc2l1ukC2tRmxlGgd9j5XEbXWGBS+WfaiwKdbJes6YcnfF0rbfjc+pJASw23K+svza
 T3a1qwB1hrooDCEMCtWJ4Hn6hMZ4ytrX86xY4lqIAa4hz1VEC0+i7rbXiM/HHceGpYv4=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZQ70-000000003UY-1BAc for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:01:55 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso4627965e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 02:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796378508; x=1796983308; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uUV6C0gOZ8n74dFKgjxIYlvpWAg5VrzdNl1+H7xdGGQ=;
 b=EEC2VNTHGgZ/qygbLqulCxmUs9TJWfPfmVnrjSnXOKZeENBrqXzNR8oVv8SQtd/k5u
 ZjxAm3y3ScpEZQIhWmhFdbUs9L2JfKyCOsIODC9Uqx9WiCWeODvOiMbwLZskgiqjRdCm
 fbv8eFxkI5JfyDvT8+uy6XaeykYMx7+DuoMnPIBXVEH9IoQyWxVp4fqRcdLYd17c2UzX
 bPCOXpGCyeyPGJILB2mf4Q+IoY3hpDiRgbNNHJPHwbCgcdlbAbHF4osTP0plZoGNBBQQ
 R/EIi37bVr6hyCaimyJzIoW8xP9Kfw9UzLLHKIzP58Uy069fU48LgBflOze62qzz43po
 y07A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796378508; x=1796983308;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uUV6C0gOZ8n74dFKgjxIYlvpWAg5VrzdNl1+H7xdGGQ=;
 b=Eo4G/CLzAJT6wJKEsoOeJqrrfEOSUKUl9McWPVaLJs/IkHhpd/pfSg4Vfja+8D2SOO
 edDoE/IeAFBRhNRbC4d8QFL6AMz8cHI+k4Xfde5LDFoRv0ohqhM3Hmh4z5llaIAPpHjS
 3anx5WRMoaMOOvJf5NQ2wo1LGVC3tMDFCQ3tELxnD2wKSA74GLWq4Fq7Uj/MYqAp0b9c
 zT87zXg4nSW/rKuafo/eCSkzT7HZFL01TryX2vGNoCSK7NSDwiqych4+R2RN+WImBK7d
 Oi2Ne+KMcOqlKPa8YiILcFm5wDwNw+X6QG9/nh4LFzWkwQkiZwUGtAWej/tLLGZjVt2u
 348w==
X-Gm-Message-State: APuU4Z+50pktguu2G4WlcO2raClzqO07XDaWx6xviQykSN0LteLkYTbM
 wy4+RHEsdZ92diVYN1yxNox6rfP8KMjMROLrlL6q3BNhO5ku+tbC497P8/hP+A/V+Tcr3sHRxwB
 yHt4b3bw42tTTPc6+URo8+0vPJVWbFFL+lvMFnBAnzUiZgdubxUrS2ORRR3IrYRnbsVij
X-Gm-Gg: AZFdTZdCvaHC+T9JT83qTUcSPJdxUBBINRHzwPL8SN5CzW5cvJAC+MmCDOo1gERSKyJ
 ps5sw76zJ6OPtrz2//fUvo5U0TAVY75L8kswG9O8eVhf48cpEKQSj2rd+6Erilh5/oi+HPA/JJG
 fbRfW4HJeuC/10twyBQ51E0ERtiIkTN2ZE2DcxSmjhLzFUHWtXKpVotfpdcoh/mwXDESNRQ+yQW
 kGgcJ9zK2/TfvADKWxbI2+ksMJJOmEspBtbXAtbmc4ZOJYV6/IiG6kNwQwWrnPccEYkQ/MfPoDe
 0EGpkzpZnSzM2VUlbvQji0doTWR9WUN0kynF11y4+tmT60W+kvk72sMujZOARZ4qCGr6z3Zb2jQ
 IHQp+pDC+idQhV5E8D31ZBW5FTLtzP5v89/zeQLZcKOs7FMWYeFsGA+knSe4dbJ/dsyxar5N58B
 SZNlq7yXPQR+ZPpBqgo6FU8O8iWJys9U3Isw6kU6emi6ytSh7u20sCtLi72viU7MBtAONL28KxU
 +dIwu05M7WdOOJ0XVJ2GoMoC6zEtoWXwyAkHOBFXzJ51e3jatuKrP6avWqppVQ72UwncPfz63kz
 9lg0NNBmcwGmQ7aJGbspmCdIYviUIaT8ZgwuQRXXacGODWIvucL4nlD/ruTB2Ht5un2qqcoRPZc
 GhxJMvvQHLbv9ZI1ZWEU/9XQtk7rvp813YMklS72QSkj9Q+vgF2gTkzub/RIr4tdqQbJEiwRvzc
 90KnqLUYA7av3XuA==
X-Received: by 2002:a05:600c:6994:b0:4bb:a5f1:fb56 with SMTP id
 5b1f17b1804b1-4bbeb8d0a44mr23916245e9.26.1796378507357; 
 Fri, 04 Dec 2026 02:01:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea25cd84sm41855075e9.3.2026.12.04.02.01.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:01:46 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 10:01:45 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988
X-Gerrit-Change-Number: 2406
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2406?usp=email>
X-Gerrit-Commit: 2817aa9ad9333cfa5ea06623b30008681b79b139
In-Reply-To: <gerrit.1796309718000.Ic4a2611bcd77f2c00fe9176ea034996cd35f7988@gerrit.openvpn.net>
References: <gerrit.1796309718000.Ic4a2611bcd77f2c00fe9176ea034996cd35f7988@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA5NzE4MDAwLkljNGEyNjExYmNkNzdmMmMwMGZlOTE3NmVhMDM0OTk2Y2QzNWY3OTg4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <21fa5f86092ad0fc48fcbb3a306033afdd673f75-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZQ70-000000003UY-1BAc
Subject: [Openvpn-devel] [S] Change in openvpn[release/2.6]: openssl_compat:
 Add X509_get0_serialNumber for OpenSSL 1.0.2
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3397110365284730872=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3397110365284730872==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="nSgV1mJSl08="; charset=UTF-8

--nSgV1mJSl08=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
406?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: openssl_compat: Add =
X509_get0_serialNumber for OpenSSL 1=2E0=2E2
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

openssl_compat: Add X509_get0_serialNumber =
for OpenSSL 1=2E0=2E2

Usage introduced in commit
a384115456c190ec7c7ec5cdf=
ae1624d6d196f31
("Reject certificates with too large serial numbers")=2E

C=
hange-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988
Signed-off-by: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406
Mess=
age-Id: <20261203161321=2E11557-1-gert@greenie=2Emuc=2Ede>
URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42409=2Eht=
ml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/=
openssl_compat=2Eh
1 file changed, 12 insertions(+), 0 deletions(-)


  git=
 pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/06/2406/3

di=
ff --git a/src/openvpn/openssl_compat=2Eh b/src/openvpn/openssl_compat=2Eh
=
index 03ece13=2E=2E42cd999 100644
--- a/src/openvpn/openssl_compat=2Eh
+++ =
b/src/openvpn/openssl_compat=2Eh
@@ -208,6 +208,18 @@
 }
 
 /**
+ * Get the=
 serial number from a X509 certificate
+ *
+ * @param x                  X5=
09 certificate
+ * @return                   The certificate serial number
=
+ */
+static inline const ASN1_INTEGER *
+X509_get0_serialNumber(const X509=
 *x)
+{
+    return (const ASN1_INTEGER *)X509_get_serialNumber((X509 *)x);=

+}
+
+/**
  * Fetch the X509 object stack from the X509 store
  *
  * @par=
am store              X509 object store

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch:=
 release/2=2E6
Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988
=
Gerrit-Change-Number: 2406
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--nSgV1mJSl08=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2406?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">openssl_compat: Add X509_get0_serialNumber for OpenSSL 1=2E0=2E2<br><br=
>Usage introduced in commit<br>a384115456c190ec7c7ec5cdfae1624d6d196f31<br>=
(&quot;Reject certificates with too large serial numbers&quot;)=2E<br><br>C=
hange-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988<br>Signed-off-by: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &=
lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2406<br>Message-Id: &lt;20261203161321=2E11557-1-gert@greenie=
=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@list=
s=2Esourceforge=2Enet/msg42409=2Ehtml<br>Signed-off-by: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/openssl_compat=2Eh<br>1 f=
ile changed, 12 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/06/2406/3</p=
re><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
<span>diff --git a/src/openvpn/openssl_compat=2Eh b/src/openvpn/openssl_com=
pat=2Eh</span><br><span>index 03ece13=2E=2E42cd999 100644</span><br><span>-=
-- a/src/openvpn/openssl_compat=2Eh</span><br><span>+++ b/src/openvpn/opens=
sl_compat=2Eh</span><br><span>@@ -208,6 +208,18 @@</span><br><span> }</span=
><br><span> </span><br><span> /**</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * Get the serial number from a X509 certificate</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * @param x                  X509 certificate</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return             =
      The certificate serial number</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static inline const ASN1_INTEGER *</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+X509_get0_serialNumber(const X509 *x)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    return (const ASN1_INTEGER *)X509_get_serialNumber((X50=
9 *)x);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/**</span><br><span>  * Fetch the X509 object sta=
ck from the X509 store</span><br><span>  *</span><br><span>  * @param store=
              X509 object store</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Demail">change 240=
6</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: release/2=2E6 </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988 </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Number: 2406 </div>
<div style=3D"display:none"> =
Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank =
Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></=
html>
--nSgV1mJSl08=--


--===============3397110365284730872==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3397110365284730872==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3397110365284730872==--

