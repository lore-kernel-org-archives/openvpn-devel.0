Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235FD606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KmWgiFuO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d00jsvjb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=E03UuPJJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MHwDGc1a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NvTaJctoi42T5lBe5Y7pvMscvLQ5ALu+f2Qj13ht/80=; b=KmWgiFuOXb66Uzz4vASxhQ5746
	qZaejk4e6zyRCbLSPu+xIL+PMhcjVvJaA72WUKo43WyNheaDg95AaEeQBRPqjkg2NbUHiHk+nHhTw
	PRNkOvSnpALUu+g+3y8lEcmQ8oVTlEZnNn488wROBjo1HU0ukJuO2uuUwTIhhAwLelCA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZQ7G-000000001dD-3Xjg;
	Fri, 04 Dec 2026 10:02:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZQ7C-000000001bx-0rNN
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:02:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wyDkVRWyHh72zU5ulEc0lGw4IsqtRWQhnHK6vqV+dhA=; b=d00jsvjbFIgUo421QzjytUygCB
 T7bx38+DzYGVD+ja0ro64nAxMyHX2JRtMNihPzztwycP6zfTvzLdCDYluQ4czlKY/qATRAhzED2Nq
 lRUzGnHU5hoUMyU1fa7IAmPUYVpWX8xZ9mW/Fzl+023aRHAsivCPGPrnUZE1rXKYREao=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wyDkVRWyHh72zU5ulEc0lGw4IsqtRWQhnHK6vqV+dhA=; b=E03UuPJJ+eodBI153TqZ6u2lJm
 iXv9Q6/BJEGQR9OBrwtlCPC5NQJcvbhhv9s5Xp9jrbKKRcQusbbFeEVFTARjRTCM6Uh1db/sQsJlH
 P0VtIyIVvq8c9FtI+s2/GCu8HFjQfqflkXu30dF4cfrEOdzQAxYHyREFhtJ17cGLJitY=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZQ70-000000004wJ-3c9U for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:01:56 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso6647525e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 02:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796378508; x=1796983308; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wyDkVRWyHh72zU5ulEc0lGw4IsqtRWQhnHK6vqV+dhA=;
 b=MHwDGc1aSK403zAl7JH+n21t1kGZ0F7rCz5tracueW467voQRE5fbe/bQt76fsy113
 qCHiUhLXJwTF586jGJhRYY4BWKpMdF3UZ6hPu7qF76SZpPqyU9WWa+sswYSYQABuiHb+
 mTMdP3aCY6zw5jpFyir0LLK/phBglGA17pjeevWVObgrX5meD2bWeu89Fzao1nuA2Krl
 58YgGS9lUlsRhAr9JLFe1xK75G7GLLxkPkutiZWok+xvIxTMsrq8HFD0qJRTY6Cpkfa3
 jk8tpbMntQmUvI9v6svGGtByNWzr3UNy2i9f5jSSAwkFwtcDqarXXf7g9rqhOXyZmQEu
 etrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796378508; x=1796983308;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wyDkVRWyHh72zU5ulEc0lGw4IsqtRWQhnHK6vqV+dhA=;
 b=j5UsTxopAGNaGVIJiGoagSzXLHjHbvGHytt7mo0wgyljoNmxZwLlLVKCxxjTHwPSdF
 hPc+uTrdZWfkBCgAy1q9m1VkuJsn2kRtWefFldczHJJzBbgowQnSmaF4ubMgZRJ5enTR
 04H0Yur/uzBB4TDS3NyHJgIFFualf/l8NYaTzIOaiyUwmjbe1YIWR65lYMo1M6/n+UqW
 waNNVYrj4H06DlHWcKBU2MXrbr92xaRofbLYnbfeWsaffB2eMWJzthKqVSJo9/u74ubM
 J0sHjtg0R18QYplSeEQR6RoS7qtGeIRICqn9BaZ4cVtR331EHHekhFf/hGdEZsd+iU1B
 D31Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHdn4qWVbFS/D46e2XXvXCI6qYHcq9pvgXoBGvL5zhEpR3gXi5p7FvjKmyHxdkRN4WlIbfshCsyyyOKQyRn@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/oHZYWPs1Tk8YyFkbdJkLL47jpfmbhtlphoQkWsVOBl9pTPOvk
 aUvbBpYMhYYdc+mAB8yA4MFd8XxljFRAefe3fByhL0fn0CweN6GXEC7v5C7QI0r40U62QD8lXYm
 eKd0NNfpyUsIl6yhs9UJt6LVzYpk32sZYvNx2DF4cq4JGFdxXSU7+YKIFWMWz8Zgz/Jli
X-Gm-Gg: AZFdTZesydcvIBETiBPOd5yADmrZQwV2xdbKvQbwWDijd2dlUiPkOXYvtQmGDq1eiOT
 WjgmapR8W82QcxgkeHRe1qOc4Vfy9cGJDPeZz/29ymskjI23z7HCJsk7RMusSdA5zg/AYQVcNhz
 icnJ1USTm5BN+AwQEkL6VdHmUorGBPzzKDY9httH44XjoWpIxDDgd106Z0z3nJ7G6mG/XqIirwR
 XkBwITSmYIGT3/dy9un1Vpm5FJf47WD8K6Sf8XCO+ZqdOGep9peRlzrw9eeGe5sYO9nBT7NlHZ1
 4OjwDZQsK/R5nngs0M3Zps7RrvWTvTTIx6p+wEfdGOU6kxKEHTIoA+4Yzg62037FlpR+aeUQPlB
 pRAk659udbXGPZPvKWRmKqZ4q75sRI5pY4TPwRmEfTy0txzxLiTbRyUJSc8YSnz9r0hLIpRBUty
 +nKu5exuNP/fxbRtYbRACscE16AbTJgsnmYsG+y8EOCISU5caTlhYBDLjEup6aWWHEe9+iPUsGL
 N6kp8alydc3l6utxgVy7hgGE6viWK3A9snWOb6BIu9S8i+hKx7ngzMOMtFKYGREvLziTwsmPbH/
 y8qXqOcNxeSErRl2UfzcIg+a7zVGP4rjXPT6zt8dM2FUQip3HB4PU0+mitv+5TXIfoxciN1tDiD
 Z7PJ8mtZJrUaHdJlZHMrFVlbHTKYTymZnW41omqPsJ0komHEyhY7l788CePLm1FBjNJPalarID4
 RI7boLimMl//BtiA==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id
 5b1f17b1804b1-4bbeb8ae760mr25342105e9.22.1796378508119; 
 Fri, 04 Dec 2026 02:01:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17426825csm4306348f8f.46.2026.12.04.02.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:01:47 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 10:01:47 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988
X-Gerrit-Change-Number: 2406
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2406?usp=email>
X-Gerrit-Commit: 2817aa9ad9333cfa5ea06623b30008681b79b139
In-Reply-To: <gerrit.1796309718000.Ic4a2611bcd77f2c00fe9176ea034996cd35f7988@gerrit.openvpn.net>
References: <gerrit.1796309718000.Ic4a2611bcd77f2c00fe9176ea034996cd35f7988@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA5NzE4MDAwLkljNGEyNjExYmNkNzdmMmMwMGZlOTE3NmVhMDM0OTk2Y2QzNWY3OTg4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <21fa5f86092ad0fc48fcbb3a306033afdd673f75-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZQ70-000000004wJ-3c9U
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4508177276869878385=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4508177276869878385==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="e0wkF/NCJXs="; charset=UTF-8

--e0wkF/NCJXs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2406?usp=3Demail )

Change subject: openssl_compat: Add X509_ge=
t0_serialNumber for OpenSSL 1=2E0=2E2
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

openssl_compat: Add X509_get0_serialNumber for Op=
enSSL 1=2E0=2E2

Usage introduced in commit
a384115456c190ec7c7ec5cdfae1624=
d6d196f31
("Reject certificates with too large serial numbers")=2E

Change-=
Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988
Signed-off-by: Frank Lichtenh=
eld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406
Message-Id=
: <20261203161321=2E11557-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Emai=
l-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42409=2Ehtml
Sig=
ned-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/openss=
l_compat=2Eh
1 file changed, 12 insertions(+), 0 deletions(-)




diff --gi=
t a/src/openvpn/openssl_compat=2Eh b/src/openvpn/openssl_compat=2Eh
index 0=
3ece13=2E=2E42cd999 100644
--- a/src/openvpn/openssl_compat=2Eh
+++ b/src/o=
penvpn/openssl_compat=2Eh
@@ -208,6 +208,18 @@
 }
 
 /**
+ * Get the serial=
 number from a X509 certificate
+ *
+ * @param x                  X509 cert=
ificate
+ * @return                   The certificate serial number
+ */
+s=
tatic inline const ASN1_INTEGER *
+X509_get0_serialNumber(const X509 *x)
+{=

+    return (const ASN1_INTEGER *)X509_get_serialNumber((X509 *)x);
+}
+
+=
/**
  * Fetch the X509 object stack from the X509 store
  *
  * @param stor=
e              X509 object store

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2406?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E=
6
Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988
Gerrit-Change=
-Number: 2406
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <frank@lic=
htenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: op=
envpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--e0wkF/NCJXs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2406?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">openssl_compat: Add X509_get0_seri=
alNumber for OpenSSL 1=2E0=2E2<br><br>Usage introduced in commit<br>a384115=
456c190ec7c7ec5cdfae1624d6d196f31<br>(&quot;Reject certificates with too la=
rge serial numbers&quot;)=2E<br><br>Change-Id: Ic4a2611bcd77f2c00fe9176ea03=
4996cd35f7988<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ec=
om&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit=
 URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406<br>Message-Id: &lt;20=
261203161321=2E11557-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Ema=
il-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42409=2Ehtml<br=
>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M sr=
c/openvpn/openssl_compat=2Eh<br>1 file changed, 12 insertions(+), 0 deletio=
ns(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;"><span>diff --git a/src/openvpn/openssl_compat=2Eh b/src/op=
envpn/openssl_compat=2Eh</span><br><span>index 03ece13=2E=2E42cd999 100644<=
/span><br><span>--- a/src/openvpn/openssl_compat=2Eh</span><br><span>+++ b/=
src/openvpn/openssl_compat=2Eh</span><br><span>@@ -208,6 +208,18 @@</span><=
br><span> }</span><br><span> </span><br><span> /**</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * Get the serial number from a X509 certifi=
cate</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * @param x                  X50=
9 certificate</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @re=
turn                   The certificate serial number</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static inline const ASN1_INTEGER *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+X509_get0_serialNumber(const X509 *x)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return (const ASN1_INTEGER *)X509_get=
_serialNumber((X509 *)x);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span>  * Fetch t=
he X509 object stack from the X509 store</span><br><span>  *</span><br><spa=
n>  * @param store              X509 object store</span><br></pre><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3De=
mail">change 2406</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2406?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<d=
iv style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"dis=
play:none"> Gerrit-Branch: release/2=2E6 </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2406 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=


</body></html>
--e0wkF/NCJXs=--


--===============4508177276869878385==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4508177276869878385==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4508177276869878385==--

