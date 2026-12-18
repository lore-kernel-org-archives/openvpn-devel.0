Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B8D606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CwBCqRbK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SZvI0kEi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eOAGBEuB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JsJyQVGf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i9ka6e5WELSZw30S7dTXax8Rb0wTomi2PRMyEvHoAyI=; b=CwBCqRbKYFMifLohkS/B9u9qV6
	nYBpj9qXw9bZE3idVL3vjPgqGO3II8dkTAhO3k6MaFAoVAOE8Y5yZV6ISCkYk3uTuf+HRDOpMSX1a
	m5TGKHny8KE5VLwPRD2/yJvm7fRIJGpVZNhd01l9sSWqm8jWEwvSVV3t9YFEdHtBrV0w=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xecY1-000000003Kz-0tnE;
	Fri, 18 Dec 2026 18:19:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xecXx-000000003Kr-1QFV
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:19:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IRFtWvQ+G+NSFsYpmo79oMHIf32yy9gdFxhiLjbIJQY=; b=SZvI0kEiZc81AbsKe9/2wb4Rzs
 QSFn7zX/FkD93/GZdZxiu5eCn0qf/BAu3kgAQWPqvwOAT9i2PVp3X29YhE3jkA4QUJ8Feggvrx2Lx
 9gwmTl6Pfq0YIA/lLeZbxfq5qech/bgSpbVXHKpHH5NrIAHBMsYcJLwRajACmorxGu9w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IRFtWvQ+G+NSFsYpmo79oMHIf32yy9gdFxhiLjbIJQY=; b=eOAGBEuByiSjoUGANqZ4cmz8St
 gaXzTRfSlPiir5xMxsEijQvqEe647cFmQKLUZIbf8fS+d0KMylniQkI+ejsTu4itCZLacz/yY881y
 T2YnCVM4UVH7CkL2VMLiW2sNZcKHNHaPzhuXuR7nCV2AjFkkdBnVKTQbKiyI+i8zAq88=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xecXv-000000003KT-2kY8 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:19:13 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4ee2f54783bso345375f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 10:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797617945; x=1798222745; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IRFtWvQ+G+NSFsYpmo79oMHIf32yy9gdFxhiLjbIJQY=;
 b=JsJyQVGfsgy2xfD4F7YgPgwj4GDz4LtjgMq5LyfwLuX0+TJRVqaMnsX9Lt+ElK8LWO
 kdpaw1/6VPsSRFRyn88h5DS87MY5F3gBA2eDbrd2fV6hIJhkfz/ob/Zu6f9I2XS2TWGE
 /HL1/baep2Fz50ozHWZVaqAziTX9Y5EC2c6iYIc3hOk7s4s2qX6JgvxY3VfT0OZqcA4F
 fOJJ6W/uzJljhgPgpsOn+CzMoRSjruBhqV5vlgQWDDtZEbxaMaYrkpzl23hk+HaVl87m
 v9AUmKm5Ou++vfavIY15Wp/D6tkUCTfEGtLCBTXh6KvjN0oHw3201JkzKd8+qF/EDnxF
 WfPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617945; x=1798222745;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=IRFtWvQ+G+NSFsYpmo79oMHIf32yy9gdFxhiLjbIJQY=;
 b=lbp0jKaIdrBjPJVLjqOiZPKWvNj2E8poemt6XUqySnmsxT8AXtoNgPg8VK4d7Olxs0
 amrnTQKuL9dU5NSopVqFKvDxcOR7EM5HebReoj1n2mOntQsX6BNiACZgDjVjIG/zT7UA
 5obwMc0lQ2lu7a7mC3TUIlvjVbrPNpj97d9AB29eXmhZ/lMM4lVMzHdpC/2CHs/+yIJx
 HNoZs/W2b55veggGwWRPOF0BmORLjh55uwgVo8IYLZbZd4ipPhJBA7YBiTCwmhg2PyPt
 N0pZ5tJXy2I9sM2xF3Kfi8Z+k8yVQkY0moeRin4tUE9DASgKTOx7odmW18nTC7SLRa2X
 dUgA==
X-Forwarded-Encrypted: i=1;
 AL+hErEn97927RGOBlxBusDASvv7zb8vBWSDp0DQ9RC7E861yXSSawsteR8+k+evM/DXOK85h+W9ETi606Fr7T4s@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGqnZoKXYqIcfPM/JYJMT5H0bnRqzQqOJFi23RAdD9LOhZrWFv6
 U/ydntfHqOFKNAIoiOBJckbAJFmOzIbLItVTRm8vgZe2MzwmbvP1zHUGpKWgoN4koyC1t59O7aI
 oqP+b0gUEFC0HGbd32C/1KABNad2jWmBOv7JYcgR7Kd4welnqbj6U1S4gdZBH0NLUdN9d
X-Gm-Gg: AZFdTZdYoiOaWHVr+g+wYnitcAiQTlgFLUbDPuORVyoydTMaiLoVCHy2tVOa/K7NUhe
 Jnt0WNpFHWYYke0dMJnZLyTpgDQvpgtHveR8GnLUlC5V7gRYUB3ztLUi4XDa33oMxbbtnhVOdMC
 6mtyRafWcDnuUCvNMZ0sBQ0j4gMk7Q4T9H1HCrJB9F6rGufm0+KmZHNbVnSckyPDr+pCG7zqyiq
 UhMX9nK8nOaMcPlBEJX2is0m8TTnfqR5SuuY9SzKV5K8PwIEJ3ZMhv8KULSmL3U42j4D1D+GLlY
 4x7viQp4xrU//9ZHFziCLpRKDQPkOzOxhe5nFSl6/PZwLIsHWUpmkbvAIUMdYyuIQwtJ1d3kMI2
 k7iEIYpObOaFj7W2+qYgUZCMOn+J7XLHCLf/+2NsgM5GKqr2GRvj86J+YnH4ktpVQeTclQ8dyfY
 64vm9FV2xZDQvNFe++dFdbNovzsUHdUnQkSs71mnwffk+wHRaiSYVycBRaWpkl25Ccvjk625Fg8
 8qY/su5zMZ7q4NuMFzdsm1yK65lD1g2N5ksTFAfdZQdI6VMnlFh9DeyAjtaPr7tXZnpe22lHIqC
 T2kbjHl4peVfLqhW1DJkGlgbTdOnP3K6Bjn6Ijj2cikFQd/E/7uvY5ssLTgHX/Jvrmu9DJGJ6A5
 z/wTAgQfxk/9ZTGwVUUpscsBu+Jp13mydDU6FF5w8D6VEISUeANa/nnCvjlLlCADPwaTHUl8rC9
 WjM6SYqvA/DCkDbO8JwSa54prR9GaJZG3YdRPZgQ==
X-Received: by 2002:a05:6000:1889:b0:492:9630:6a7f with SMTP id
 ffacd0b85a97d-4ed7201bf93mr4281770f8f.55.1797617944932; 
 Fri, 18 Dec 2026 10:19:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb639015a1sm16303152f8f.25.2026.12.18.10.19.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:19:04 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 18:19:04 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60
X-Gerrit-Change-Number: 2435
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2435?usp=email>
X-Gerrit-Commit: 5726a2958d1d9bb27c8b5f38298a67e0da577c97
In-Reply-To: <gerrit.1797361094000.Ie90e37222792eafdaaa9ecc102af2f18a665ae60@gerrit.openvpn.net>
References: <gerrit.1797361094000.Ie90e37222792eafdaaa9ecc102af2f18a665ae60@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYxMDk0MDAwLkllOTBlMzcyMjI3OTJlYWZkYWFhOWVjYzEwMmFmMmYxOGE2NjVhZTYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <49393b8c6e02fb4a6394249ad1edd47fdba77f4c-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xecXv-000000003KT-2kY8
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: openvpnmsica: print
 wide strings with %ls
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
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0011652047418648789=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0011652047418648789==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="+K+g3rJ/6xI="; charset=UTF-8

--+K+g3rJ/6xI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2435?usp=3Demail )

Change subject: openvpnmsica: print wide st=
rings with %ls
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


openvpnmsica: print wide strings with %ls

Three error messages passed a =
wide string to "%s"=2E vsnprintf() then
reads the UTF-16 string as narrow a=
nd prints only its first character=2E

Change-Id: Ie90e37222792eafdaaa9ecc1=
02af2f18a665ae60
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Ack=
ed-by: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit URL: https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2435
Message-Id: <20261218143820=2E28729-1-gert@gre=
enie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261218143=
820=2E28729-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
---
M src/openvpnmsica/openvpnmsica=2Ec
1 file changed, 3 =
insertions(+), 3 deletions(-)




diff --git a/src/openvpnmsica/openvpnmsic=
a=2Ec b/src/openvpnmsica/openvpnmsica=2Ec
index 0ae8992=2E=2E78f68a5 100644=

--- a/src/openvpnmsica/openvpnmsica=2Ec
+++ b/src/openvpnmsica/openvpnmsic=
a=2Ec
@@ -290,7 +290,7 @@
     {
         SetLastError(uiResult); /* MSDN d=
oes not mention MsiSetProperty() to set GetLastError()=2E But
             =
                       we do have an error code=2E Set last error manually=
=2E */
-        msg(M_NONFATAL | M_ERRNO, "%s: MsiSetProperty(\"%s\") faile=
d", __FUNCTION__,
+        msg(M_NONFATAL | M_ERRNO, "%s: MsiSetProperty(\"=
%ls\") failed", __FUNCTION__,
             szAdaptersPropertyName);
       =
  goto cleanup_szAdaptersActive;
     }
@@ -300,7 +300,7 @@
         /* MSD=
N does not mention MsiSetProperty() to set GetLastError()=2E But
          =
* we do have an error code=2E Set last error manually=2E */
         SetLas=
tError(uiResult);
-        msg(M_NONFATAL | M_ERRNO, "%s: MsiSetProperty(\"=
%s\") failed", __FUNCTION__,
+        msg(M_NONFATAL | M_ERRNO, "%s: MsiSet=
Property(\"%ls\") failed", __FUNCTION__,
             szActiveAdaptersPrope=
rtyName);
         goto cleanup_szAdaptersActive;
     }
@@ -437,7 +437,7 @=
@
     if (!ShellExecuteEx(&sei))
     {
         uiResult =3D GetLastError=
();
-        msg(M_NONFATAL | M_ERRNO, "%s: ShellExecuteEx(%s) failed", __F=
UNCTION__, szPath);
+        msg(M_NONFATAL | M_ERRNO, "%s: ShellExecuteEx(=
\"%ls\") failed", __FUNCTION__, szPath);
         goto cleanup_malloc_szPat=
h;
     }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2435?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merg=
ed
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie90e372=
22792eafdaaa9ecc102af2f18a665ae60
Gerrit-Change-Number: 2435
Gerrit-PatchSe=
t: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Revi=
ewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Lev Stipak=
ov <lstipakov@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>

--+K+g3rJ/6xI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2435?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">openvpnmsica: print wide strings w=
ith %ls<br><br>Three error messages passed a wide string to &quot;%s&quot;=
=2E vsnprintf() then<br>reads the UTF-16 string as narrow and prints only i=
ts first character=2E<br><br>Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a6=
65ae60<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>A=
cked-by: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt;<br>Gerrit URL: https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2435<br>Message-Id: &lt;20261218143820=
=2E28729-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/=
openvpn-devel/20261218143820=2E28729-1-gert@greenie=2Emuc=2Ede<br>Signed-of=
f-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpnm=
sica/openvpnmsica=2Ec<br>1 file changed, 3 insertions(+), 3 deletions(-)<br=
><br></pre>
<pre style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;"><span>diff --git a/src/openvpnmsica/openvpnmsica=2Ec b/src/openvpn=
msica/openvpnmsica=2Ec</span><br><span>index 0ae8992=2E=2E78f68a5 100644</s=
pan><br><span>--- a/src/openvpnmsica/openvpnmsica=2Ec</span><br><span>+++ b=
/src/openvpnmsica/openvpnmsica=2Ec</span><br><span>@@ -290,7 +290,7 @@</spa=
n><br><span>     {</span><br><span>         SetLastError(uiResult); /* MSDN=
 does not mention MsiSetProperty() to set GetLastError()=2E But</span><br><=
span>                                    we do have an error code=2E Set la=
st error manually=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        msg(M_NONFATAL | M_ERRNO, &quot;%s: MsiSetProperty(\&quot;%s\&quo=
t;) failed&quot;, __FUNCTION__,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        msg(M_NONFATAL | M_ERRNO, &quot;%s: MsiSetProperty(\&qu=
ot;%ls\&quot;) failed&quot;, __FUNCTION__,</span><br><span>             szA=
daptersPropertyName);</span><br><span>         goto cleanup_szAdaptersActiv=
e;</span><br><span>     }</span><br><span>@@ -300,7 +300,7 @@</span><br><sp=
an>         /* MSDN does not mention MsiSetProperty() to set GetLastError()=
=2E But</span><br><span>          * we do have an error code=2E Set last er=
ror manually=2E */</span><br><span>         SetLastError(uiResult);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_NONFATAL | M_ER=
RNO, &quot;%s: MsiSetProperty(\&quot;%s\&quot;) failed&quot;, __FUNCTION__,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_NONFA=
TAL | M_ERRNO, &quot;%s: MsiSetProperty(\&quot;%ls\&quot;) failed&quot;, __=
FUNCTION__,</span><br><span>             szActiveAdaptersPropertyName);</sp=
an><br><span>         goto cleanup_szAdaptersActive;</span><br><span>     }=
</span><br><span>@@ -437,7 +437,7 @@</span><br><span>     if (!ShellExecute=
Ex(&amp;sei))</span><br><span>     {</span><br><span>         uiResult =3D =
GetLastError();</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  msg(M_NONFATAL | M_ERRNO, &quot;%s: ShellExecuteEx(%s) failed&quot;, __FU=
NCTION__, szPath);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       msg(M_NONFATAL | M_ERRNO, &quot;%s: ShellExecuteEx(\&quot;%ls\&quot;=
) failed&quot;, __FUNCTION__, szPath);</span><br><span>         goto cleanu=
p_malloc_szPath;</span><br><span>     }</span><br></pre><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2435?usp=3Demail">chan=
ge 2435</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2435?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2435 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Lev Stipakov &lt;lstipakov@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--+K+g3rJ/6xI=--


--===============0011652047418648789==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0011652047418648789==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0011652047418648789==--

