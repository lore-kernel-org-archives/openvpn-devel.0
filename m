Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2BE606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SI1kpXHi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YzOaORNR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VyRPIoNg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=F+VTK9mC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bQirX6xTmhS6NWD0cJKwCGaeWoYLU5Gliv3sJq+OERo=; b=SI1kpXHiTcA0EHWI+1deB9ayKA
	EeDSwZJHfjBUzbsAUM5y68Y2+4l2XMCpgUk7mJ2GwQ0DqhjHZ50GAeDS+R8Q/r/oTFku8BXnN274Z
	5HiGl5acBuJDc2+xAqrvWlpju1MY6j+g2+3uGFQjb7QOQLsQfyXQA8Hn6Ns6XJLX1VBM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKrZ-0000000048N-2UkO;
	Wed, 23 Dec 2026 11:50:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgKrI-00000000483-3DgE
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:50:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=53ni7tT7ELI0LTJT3Iar4TUdC68Zfye96Q9L3kxJTss=; b=YzOaORNRz9+0h4cARZDoQMu024
 A9YOjG+u7KQU3BaUDoUtjdaT5aOd0eF5d2Lk5URsYZrNBxoBb+stye55WXfl6DQXMfTKYwaM9trko
 BUTqBcrpyqkzaonnptNl19pMcdw2/MzBhqjs9thch+hdOcOmO2pJxTe/Zu565aXsQbMc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=53ni7tT7ELI0LTJT3Iar4TUdC68Zfye96Q9L3kxJTss=; b=VyRPIoNgR4S/RMvzpzWRdyCeZL
 UQKkOoOfv3fC4Crz//sWN7xu2noGb2SETPNkDFBKHmJM2BZndYMu3eZw4ZrdYq4PghJzvvrJmbDsg
 6Wa8uS3BWw0OeiEmcqEhCmscziMsDw3IrCpvpuqk9gjW9PyYkmti6MXldzZeC5LBMhNw=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgKrA-000000004fS-40pD for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:50:10 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso1627571f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 03:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798026602; x=1798631402; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=53ni7tT7ELI0LTJT3Iar4TUdC68Zfye96Q9L3kxJTss=;
 b=F+VTK9mCh76CLP5YvA9Yu7sSF3MmzHvWU94yhRlIf3cpdY1T0X8de6OYzzIMPgglqV
 HI7yH5/nRa0emzPF/KVO39IhQHpynHXAevmFWLmaSpPSFUD8k/cl7ocrArwNoKWGTRqy
 Be6VOAZ+mSdpv1K9ZOG4wAYWjXWzMAy9k+n5CoIfqiSNAegfdIbl1LIitH/60CipH90c
 G2fNGlrgsg2ojvoTH3SDlqUS3jRHhMkL/8C8OIg3ORGO+Ebok+U6L2FJw7u4PXbnrplq
 VD0EN+hgfTZSowpqD1nKv3v3gpo+4+QH/KWhbuCM/Z2o9C2LpbrERovKhgPxmU+DHaBu
 aHow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026602; x=1798631402;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=53ni7tT7ELI0LTJT3Iar4TUdC68Zfye96Q9L3kxJTss=;
 b=O3WPe8RMYVlT44Tbj+2l23thXFNcKuKS+bkhg6KhkxpYobU2AMGFyBlNoogdqL1+Ed
 oB1V1qvfvzgaI5sAyOeAmeXK0AZQ7cvMfOD8VUA/MlRy+6Zs0aWxG1gxvlxvmaS9Or9b
 I07ors/rkGPM9GXlKxGWme2B8COA/M+BTLUom+ii661KnK3m8ns7QxntmGVOsaohQke6
 woSx7vY6+s4xQale/brtzjrN/h5UHGf/5Z1qlJuKX/6iRKeseEc4NWufXSM3MYVN0qib
 AaBI4ciEjvPatdgP6uvatCKkic3+NG91EUxaAzFLS166CmumlQKnJKCAdPe21TYej/M6
 IHTw==
X-Forwarded-Encrypted: i=1;
 AL+hErGxCwaVZSYHmZrCRq54nl5oYdj393UuE9Vs4qTb3gPMyjoxxwK87/pNeyrJMvKFHkMbPrfvPSN7q/INhyZC@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE716gUAOtpvof9OPuWz4zpJ31tgZmcwpAStwm/98Xk/FHIKseF
 DWGxhvIKHAtirPySC3CDgniKIq0PnZvG3vLeJaxr6todVfed1l0mvRotQ/sWdrXrGCX13LylzyP
 Sn9uf5gyIqIZty8AH/r/LCnP1uMF9HgBO41Oph3OmFEW4KWLqGKK68Gi13msp+l9vJv/N
X-Gm-Gg: AZFdTZdz78f04V5ruoOLdfteq8g23X25mY1DzDM6FczsPjLmyVWBs3Qg56wO/nK7njG
 n+UK3lay+InRY1b5HhkpnT8O/tt4YwYyEO4o7UPWZuRwLEOfswQKCuijnyEI5KWm5Ka5gdfzBxl
 zR+23zTOu6sM6YiCE8riXTUuLb3VSxAREJ09ms0hNCZyJD0qwhujF/m9h7jTp8KqCi/IsSqkpb0
 GxJpMwSKjvd+WxJ3NNSZ6jkD1VJr1+dNpUvm/AW7NiilDtXfiYF4fVQuAf8Fyu6OV5G/xAfDnoF
 GPSkbqfTHE+S7hVvp/t+7Nlm4zirVam7HjDX5UrWxaFnic6ZgwgerT+N+DjbrS8TbcLWOd8VCBN
 aSKwy2XNI4r5/jF6twRd28WqV6jA5QCl7xI0c/oTUdsXTRtlhRcqSOfObEhdsTqQmDjIgsOdy9E
 kf/StNHCBjMka3RdRhrJs3faOpUSCKsdWxNW544mIKzP9t7h0XyD6oUqKKQ/w5GKZA15+8ctm+d
 lkoVt2QSzIME8IQeBM9SAARECmz+UQUS1K56AX2r6uRN79tkSv/neLNISJg8smmQLztvK7KTbII
 xc+SrGEcB30UDb7g8zT6sKwwhS0gjdFYGI0cgbsPh9UZ+E2Ty3CX/p2RpmbTsZ9ofOuldJEl9li
 7gKfEXuPG4rQUvhX5gBtjsv2rhAeEjMwtsUpXMXK8NLTyiKc8oZToTkXxRG4MaUy+/H/spmuYjW
 4Zag15XRvA0AH9pWbpicplydDi4GZXE3iHWOkFFIUi1++Xy04gq6NbxrRM5T8=
X-Received: by 2002:a05:6000:268a:b0:4f1:3e58:85bf with SMTP id
 ffacd0b85a97d-4f13e5889ffmr4820121f8f.3.1798026602226; 
 Wed, 23 Dec 2026 03:50:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm12981593f8f.47.2026.12.23.03.50.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:50:01 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 11:50:01 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53
X-Gerrit-Change-Number: 2455
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2455?usp=email>
X-Gerrit-Commit: 5a746331f7227a42997eeb6f08e42afe182f49a7
In-Reply-To: <gerrit.1797861053000.Ibefd744058dbda526527005e9e749cd8548bdf53@gerrit.openvpn.net>
References: <gerrit.1797861053000.Ibefd744058dbda526527005e9e749cd8548bdf53@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODYxMDUzMDAwLkliZWZkNzQ0MDU4ZGJkYTUyNjUyNzAwNWU5ZTc0OWNkODU0OGJkZjUzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <94aa909aad6c346049dbb0e9d37168307239922e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgKrA-000000004fS-40pD
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options_parse:
 Change index parameter of check_push_update_option_fla...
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
Content-Type: multipart/mixed; boundary="===============1779449677398362415=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1779449677398362415==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="IVqRNwMaY2E="; charset=UTF-8

--IVqRNwMaY2E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2455?usp=3Demail )

Change subject: options_parse: Change index=
 parameter of check_push_update_option_flags to size_t
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options_parse: Change index par=
ameter of check_push_update_option_flags to size_t

This avoids sign conver=
sion warnings=2E

Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53
Sign=
ed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Coj=
ocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2455
Message-Id: <20261222220529=2E26086-1-gert@greenie=2Emuc=2Ed=
e>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=
=2Enet/msg42885=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede=
>
---
M src/openvpn/options_parse=2Ec
M src/openvpn/options_util=2Ec
M src/=
openvpn/options_util=2Eh
M tests/unit_tests/openvpn/test_push_update_msg=2E=
c
4 files changed, 4 insertions(+), 13 deletions(-)




diff --git a/src/op=
envpn/options_parse=2Ec b/src/openvpn/options_parse=2Ec
index 404f914=2E=2E=
e0a8887 100644
--- a/src/openvpn/options_parse=2Ec
+++ b/src/openvpn/option=
s_parse=2Ec
@@ -521,7 +521,7 @@
         CLEAR(p);
         ++line_num;
   =
      uint64_t push_update_option_flags =3D 0;
-        int i =3D 0;
+     =
   size_t i =3D 0;
 
         /* skip leading spaces matching the behaviour=
 of parse_line */
         while (isspace(line[i]))
diff --git a/src/openvp=
n/options_util=2Ec b/src/openvpn/options_util=2Ec
index 23fdac7=2E=2Efbf2be=
d 100644
--- a/src/openvpn/options_util=2Ec
+++ b/src/openvpn/options_util=
=2Ec
@@ -211,13 +211,8 @@
                                            "rout=
e-metric", "topology",
                                            "tun-mtu=
", "keepalive" };
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma G=
CC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#en=
dif
-
 bool
-check_push_update_option_flags(char *line, int *i, uint64_t *f=
lags)
+check_push_update_option_flags(char *line, size_t *i, uint64_t *flag=
s)
 {
     *flags =3D 0;
     bool opt_is_updatable =3D false;
@@ -278,10 +=
273,6 @@
     return true;
 }
 
-#if defined(__GNUC__) || defined(__clang__=
)
-#pragma GCC diagnostic pop
-#endif
-
 bool
 apply_pull_filter(const stru=
ct options *o, char *line)
 {
diff --git a/src/openvpn/options_util=2Eh b/s=
rc/openvpn/options_util=2Eh
index 5226a6f=2E=2Ee9c037d 100644
--- a/src/ope=
nvpn/options_util=2Eh
+++ b/src/openvpn/options_util=2Eh
@@ -112,6 +112,6 @=
@
  *         - The `line` parameter is empty or `NULL`=2E
  *         - Th=
e `?` flag is absent and the option is not updatable=2E
  */
-bool check_pu=
sh_update_option_flags(char *line, int *i, uint64_t *flags);
+bool check_pu=
sh_update_option_flags(char *line, size_t *i, uint64_t *flags);
 
 #endif /=
* ifndef OPTIONS_UTIL_H_ */
diff --git a/tests/unit_tests/openvpn/test_push=
_update_msg=2Ec b/tests/unit_tests/openvpn/test_push_update_msg=2Ec
index a=
93f916=2E=2E08e007d 100644
--- a/tests/unit_tests/openvpn/test_push_update_=
msg=2Ec
+++ b/tests/unit_tests/openvpn/test_push_update_msg=2Ec
@@ -42,7 +4=
2,7 @@
     while (buf_parse(buf, ',', line, sizeof(line)))
     {
        =
 uint64_t push_update_option_flags =3D 0;
-        int i =3D 0;
+        si=
ze_t i =3D 0;
 
         if (is_update || options->pull_filter_list)
      =
   {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibefd744058dbda=
526527005e9e749cd8548bdf53
Gerrit-Change-Number: 2455
Gerrit-PatchSet: 4
Ge=
rrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>

--IVqRNwMaY2E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2455?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">options_parse: Change index parame=
ter of check_push_update_option_flags to size_t<br><br>This avoids sign con=
version warnings=2E<br><br>Change-Id: Ibefd744058dbda526527005e9e749cd8548b=
df53<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br=
>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455<br>Message-Id: &lt;20261222220=
529=2E26086-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archiv=
e=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42885=2Ehtml<br>Signed-o=
ff-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn=
/options_parse=2Ec<br>M src/openvpn/options_util=2Ec<br>M src/openvpn/optio=
ns_util=2Eh<br>M tests/unit_tests/openvpn/test_push_update_msg=2Ec<br>4 fil=
es changed, 4 insertions(+), 13 deletions(-)<br><br></pre>
<pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/openvpn/options_parse=2Ec b/src/openvpn/options_parse=2Ec</span><br><sp=
an>index 404f914=2E=2Ee0a8887 100644</span><br><span>--- a/src/openvpn/opti=
ons_parse=2Ec</span><br><span>+++ b/src/openvpn/options_parse=2Ec</span><br=
><span>@@ -521,7 +521,7 @@</span><br><span>         CLEAR(p);</span><br><sp=
an>         ++line_num;</span><br><span>         uint64_t push_update_optio=
n_flags =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 int i =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  size_t i =3D 0;</span><br><span> </span><br><span>         /* skip leadin=
g spaces matching the behaviour of parse_line */</span><br><span>         w=
hile (isspace(line[i]))</span><br><span>diff --git a/src/openvpn/options_ut=
il=2Ec b/src/openvpn/options_util=2Ec</span><br><span>index 23fdac7=2E=2Efb=
f2bed 100644</span><br><span>--- a/src/openvpn/options_util=2Ec</span><br><=
span>+++ b/src/openvpn/options_util=2Ec</span><br><span>@@ -211,13 +211,8 @=
@</span><br><span>                                            &quot;route-m=
etric&quot;, &quot;topology&quot;,</span><br><span>                        =
                    &quot;tun-mtu&quot;, &quot;keepalive&quot; };</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(_=
_GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> bool</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-check_push_update_option_flags(char=
 *line, int *i, uint64_t *flags)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+check_push_update_option_flags(char *line, size_t *i, uint64_t=
 *flags)</span><br><span> {</span><br><span>     *flags =3D 0;</span><br><s=
pan>     bool opt_is_updatable =3D false;</span><br><span>@@ -278,10 +273,6=
 @@</span><br><span>     return true;</span><br><span> }</span><br><span> <=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) =
|| defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span> bool</span><br><span> apply_pull_filter(const struct options *o, ch=
ar *line)</span><br><span> {</span><br><span>diff --git a/src/openvpn/optio=
ns_util=2Eh b/src/openvpn/options_util=2Eh</span><br><span>index 5226a6f=2E=
=2Ee9c037d 100644</span><br><span>--- a/src/openvpn/options_util=2Eh</span>=
<br><span>+++ b/src/openvpn/options_util=2Eh</span><br><span>@@ -112,6 +112=
,6 @@</span><br><span>  *         - The `line` parameter is empty or `NULL`=
=2E</span><br><span>  *         - The `?` flag is absent and the option is =
not updatable=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-bool check_push_update_option_flags(char *line, int *i, uin=
t64_t *flags);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool =
check_push_update_option_flags(char *line, size_t *i, uint64_t *flags);</sp=
an><br><span> </span><br><span> #endif /* ifndef OPTIONS_UTIL_H_ */</span><=
br><span>diff --git a/tests/unit_tests/openvpn/test_push_update_msg=2Ec b/t=
ests/unit_tests/openvpn/test_push_update_msg=2Ec</span><br><span>index a93f=
916=2E=2E08e007d 100644</span><br><span>--- a/tests/unit_tests/openvpn/test=
_push_update_msg=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pu=
sh_update_msg=2Ec</span><br><span>@@ -42,7 +42,7 @@</span><br><span>     wh=
ile (buf_parse(buf, &#39;,&#39;, line, sizeof(line)))</span><br><span>     =
{</span><br><span>         uint64_t push_update_option_flags =3D 0;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        int i =3D 0;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        size_t i =3D 0;</spa=
n><br><span> </span><br><span>         if (is_update || options-&gt;pull_fi=
lter_list)</span><br><span>         {</span><br></pre><p>To view, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455?usp=3Demail">change=
 2455</a>=2E To unsubscribe, or for help writing mail filters, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</=
p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsco=
pe itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link it=
emprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: Ibefd744058dbda526527005e9e749cd8548bdf53 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2455 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichten=
held &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@m=
ailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--IVqRNwMaY2E=--


--===============1779449677398362415==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1779449677398362415==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1779449677398362415==--

