Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8F6606A322
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eR/UWIeO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PCv7WocK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Pin+7N6a;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=B6neLoKK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J+5zJxi9vCmFLr3zUH6hnRFDXEF4jaNAkjSsD9u7obE=; b=eR/UWIeO6QNLAo/GuoIfR/Syha
	P6pUpUfjDdeVXlW4f0mTZH5haFuPANggbpQ9x0+pM6Q7aHdHfApj9ZhE3vOJGLPzhRXlrfZr5T3aA
	NKMcOHfQlF5j3eu834strS9IPlzgi9tQL+YsQW2eb3yMODZiegcAtSS/WEFtVKyIZW2A=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYjSl-000000007c0-3Naf;
	Wed, 02 Dec 2026 12:29:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYjSk-000000007Xo-1x7P
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 12:29:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+QvMXrIBViJe9ejI/S8QtkHDcIL9bWeeaNYa6Xf3uOs=; b=PCv7WocKBh1N+9Ss0yEYipV1eg
 1aUQWdwzr66OtJXtLj0YL7YEk0TxgEvc7fA3N1VsyZPdAYB/Tg1pSNcmoXq1MSA2veZQRy6k9vNw4
 PzszZnhZx1Vr9h8gNMmLR+ziw+gvl2MB/E5KNoOzJXqRrXwO0EDFoJK/GO8NPYt79CNQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+QvMXrIBViJe9ejI/S8QtkHDcIL9bWeeaNYa6Xf3uOs=; b=Pin+7N6aNlTXfLn6vqVUaK/fj2
 wBRuK3wEqC7UhEEGQZwE9/ayUpTuk59W5ESnGOtlZ1DSjUdp9Wd/XY/rq1T6HiD56/iXiwc03Q/0h
 rK5vWlm0CF265uyaQqJGakAscZeuB/T0uc/NawO4GBWjItmxXJZ2JdlIhZ+rm04zKYd0=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYjSU-000000003FQ-2D7s for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 12:29:15 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-491846221ffso11382080f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 04:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796214548; x=1796819348; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+QvMXrIBViJe9ejI/S8QtkHDcIL9bWeeaNYa6Xf3uOs=;
 b=B6neLoKKX5cgXjajf+sLlIiemOAn/ES6L9nx4EJ5UfU7XUBGoQENj96h+0cdtfMiKU
 XwD5s/xZtqjSG/YqyjF+IS/DO2+aHsOE60S7+nCtbmBAB9tUFATNBUsnykJPay2Vqx6z
 o3ZYK4JD26XtmHs/SuYmO/5t+2w903DAzqjx4YdVMzp+YhhfjZKdnf3mrwf/zu/k1yJ1
 5ZeukRt854JMexxmSqq9XFOv06GxHunIzM2kjVObuC4f/a6xa2o3apTf/DtqfSz+iotn
 Lwb/iLuKHGZ5hfpY39L6Xii3+AXIMocIgRX/SmigU2xalYprtI/miibew5eFYOuCLF0j
 CRyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796214548; x=1796819348;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+QvMXrIBViJe9ejI/S8QtkHDcIL9bWeeaNYa6Xf3uOs=;
 b=MfS1xuPJZwFR4SlU8TncAEb8Vyfe2W8MT2giESUj7LSpsJ8TsslqT+uKR+jUMdO4kD
 8r6p5o0LDfBZxJVUVvlERBAkz/I46jdz3sojkSe1uglp50g/+5RTrZojAoGOXsNmp3TQ
 RWZbGqh94ozbgltkh3VYlgcr7RAYxoVSGh2NLWHJdrW9A5I91YRJVdYjOAuWMpiNOFv7
 FnguDgU9WEVfuHGDc5x8BJIriIU1Lmoh6Z59bvo527aY8eBggPbWvcB3ioryJvhIXcNH
 R6zkFB+hissRKK+CVGelOZXjy8AfBHsJYqQ1fB8sXuNq/SvKoEJxc5xqWsvE7NnXZ27/
 PRdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGwagNYvXXgLPQ8gfc+vlPdIjgYRrIc9z4hhRfRy7UOpt6+/iSSUFkxhENSPB1VGon5bYj1AKdD8HakIQZw@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+lAKdRCx0BqyaCFE/IFYd+rs/5mj57ugtUd6238NFXophZCRSC
 mbQZt97GvJ5RWtxABCXoVNx2JHefn5/Hh62lLtBjSWaf9aX7l8+qECTcFiqFFZUSMJhdIROuvdb
 zNihL//+keSinFKc+OnyoAAW01KePFOlRXuiWvw/yAWO+cpOXzAWXk1AU4Ot/L3Av/utRmw9fzd
 F+dK/1kg==
X-Gm-Gg: AZFdTZc2y6JlCXbYGlo49npGZFSHTCMs2m1VnMvxZNJHbVsglnU7teSrNJ4xWMN6ebr
 QwOryMX/XubpXjw2koJ+xRfaeal4Kv43our7HVYZyEYBDK/yXuarTQ0nKepUnaQ9RP2Zo7i4Sl4
 YNqn16OThSdbxcx7l/+t8W+NQrg/M6D/jfRX6L+jFzcHYG5kMF3wt/esFbNEI9iJI0cR3zeM6As
 s2HiqSVyGfGT5vB0nUmm88byLwt8cFKPIsjTNFGa9lJkq4axZxRE9cfSxuEGe8Op0eLwC5Bd8sl
 JRr2F4zqkYUHKYGMah6PqTVu3LN8+vl/i1J2IByrzQFfNkxEHcFHiuOoV6gplgI6KC+Z3rBanrc
 Ou6Nu+lBB6rPcNTa4xrbG8+IZlT/z4xxuqHQBiOqQp67pvWQaThbrOwJy9TYwhoZOcEB0N4UNWD
 R7LtdBAL2tKWJbZv1BUk0uIZfpGW7C8eu8FFfBHYtLEOPq586nCzTYiIBcA9JRyn/mjmWwu4KSh
 j+Ev5yqwZGNALUYe6i6A0C0pOVF5gYoFnzRdmOd/eXH71wngadpSXLedJjC8zZQwIEui1t2+WPN
 J8tSFmTx7dajc7Lxh5JNVnZmVSc8v4Ob+gqiEeajLEDPozJkm/jTzLz0H8mTjGLzNR4QqxNa5EG
 ThoGSCQOiXE9oMQoNqpehNxBTr217+0A0O9QOsZQHnEPQWai6hPuk38QoBr0vT0OAKBnzT7r1T0
 sv/6aCNkiWgaDLpQ==
X-Received: by 2002:a5d:4dcc:0:b0:493:d5f0:4e68 with SMTP id
 ffacd0b85a97d-4abb45c819bmr61409905f8f.36.1796214547829; 
 Wed, 02 Dec 2026 04:29:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2e6dsm74207632f8f.6.2026.12.02.04.29.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:29:07 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 12:29:07 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f
X-Gerrit-Change-Number: 2389
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2389?usp=email>
X-Gerrit-Commit: 731de6fed960f5a874ba1802ec261717485833b1
In-Reply-To: <gerrit.1796205990000.I24d3e80182e4121b3d84c3bdc07d3172f872da8f@gerrit.openvpn.net>
References: <gerrit.1796205990000.I24d3e80182e4121b3d84c3bdc07d3172f872da8f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjA1OTkwMDAwLkkyNGQzZTgwMTgyZTQxMjFiM2Q4NGMzYmRjMDdkMzE3MmY4NzJkYThmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c573ecd88c8c994365063a2aefdbb30312a408da-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYjSU-000000003FQ-2D7s
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Add cast to
 BN_num_bytes return value for AWS-LC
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
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6342505623606498571=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6342505623606498571==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="tupZt+mAC+0="; charset=UTF-8

--tupZt+mAC+0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2389?usp=3Demail )

Change subject: Add cast to BN_num_bytes re=
turn value for AWS-LC
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

Add cast to BN_num_bytes return value for AWS-LC

The return val=
ue of BN_num_bytes is int in OpenSSL but unsigned int in
AWS-LC=2E This cau=
sed a compiler warning, and causes builds with
-Werror=3Dsign-conversion to=
 fail=2E This commit casts the return value to
unsigned int=2E

Change-Id: =
I24d3e80182e4121b3d84c3bdc07d3172f872da8f
Signed-off-by: Max Fillinger <max=
imilian=2Efillinger@sentyron=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389
Mess=
age-Id: <20261202115302=2E879-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=
=2Ekernel=2Eorg/openvpn-devel/20261202115302=2E879-1-gert@greenie=2Emuc=2Ed=
e
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/s=
sl_verify_openssl=2Ec
1 file changed, 5 insertions(+), 1 deletion(-)




di=
ff --git a/src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify_open=
ssl=2Ec
index ee29691=2E=2Ebb5d26d 100644
--- a/src/openvpn/ssl_verify_open=
ssl=2Ec
+++ b/src/openvpn/ssl_verify_openssl=2Ec
@@ -61,7 +61,11 @@
     BI=
GNUM *bn_serial =3D ASN1_INTEGER_to_BN(asn1_i, NULL);
     if (bn_serial !=
=3D NULL)
     {
-        int size =3D BN_num_bytes(bn_serial);
+        /*=
 Cast the return value of BN_num_bytes to unsigned int because it is
+     =
    * int in OpenSSL and unsigned int in AWS-LC=2E The return value of
+   =
      * BN_num_bytes should never be negative, and if it is, the cast will
=
+         * turn it into an unacceptably large value which will fail this c=
heck=2E */
+        unsigned int size =3D (unsigned int)BN_num_bytes(bn_ser=
ial);
         size_ok =3D size <=3D MAX_SERIAL_SIZE;
     }
     BN_free(b=
n_serial);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
389?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merge=
d
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I24d3e801=
82e4121b3d84c3bdc07d3172f872da8f
Gerrit-Change-Number: 2389
Gerrit-PatchSet=
: 2
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojo=
caru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>

--tupZt+mAC+0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2389?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Add cast to BN_num_bytes return va=
lue for AWS-LC<br><br>The return value of BN_num_bytes is int in OpenSSL bu=
t unsigned int in<br>AWS-LC=2E This caused a compiler warning, and causes b=
uilds with<br>-Werror=3Dsign-conversion to fail=2E This commit casts the re=
turn value to<br>unsigned int=2E<br><br>Change-Id: I24d3e80182e4121b3d84c3b=
dc07d3172f872da8f<br>Signed-off-by: Max Fillinger &lt;maximilian=2Efillinge=
r@sentyron=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg=
&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389<br>Mess=
age-Id: &lt;20261202115302=2E879-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: http=
s://lore=2Ekernel=2Eorg/openvpn-devel/20261202115302=2E879-1-gert@greenie=
=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<=
br>---<br>M src/openvpn/ssl_verify_openssl=2Ec<br>1 file changed, 5 inserti=
ons(+), 1 deletion(-)<br><br></pre>
<pre style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/ssl_verify_=
openssl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>index ee29=
691=2E=2Ebb5d26d 100644</span><br><span>--- a/src/openvpn/ssl_verify_openss=
l=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify_openssl=2Ec</span><br><s=
pan>@@ -61,7 +61,11 @@</span><br><span>     BIGNUM *bn_serial =3D ASN1_INTE=
GER_to_BN(asn1_i, NULL);</span><br><span>     if (bn_serial !=3D NULL)</spa=
n><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     int size =3D BN_num_bytes(bn_serial);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        /* Cast the return value of BN_num_bytes to =
unsigned int because it is</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+         * int in OpenSSL and unsigned int in AWS-LC=2E The return v=
alue of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * B=
N_num_bytes should never be negative, and if it is, the cast will</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+         * turn it into an un=
acceptably large value which will fail this check=2E */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        unsigned int size =3D (unsigned=
 int)BN_num_bytes(bn_serial);</span><br><span>         size_ok =3D size &lt=
;=3D MAX_SERIAL_SIZE;</span><br><span>     }</span><br><span>     BN_free(b=
n_serial);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2389?usp=3Demail">change 2389</a>=2E To unsubscribe=
, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: I24d3e80182e4121b3d84c3=
bdc07d3172f872da8f </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2389 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=2E=
net&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>

</body></html>
--tupZt+mAC+0=--


--===============6342505623606498571==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6342505623606498571==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6342505623606498571==--

