Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED55606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VCRQuzHo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ooyl2tvk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FUv6zh1R;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SKs1vlvI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=QcScFsoxcbFQXQkuDxj8kWphtplYsgDM3apqAibA59E=; b=VCRQuzHonpd9RtDt8DYittp/Wl
	1x12HgqzQi7TZaRKAXj9/LhvyFDB0CltEZ/mdaShWj/JuGc39T8I5AdDMqpQa8k/Hda70Tk78YXNE
	u2K9yGBxvW7crn5XXvnTDgmMd8VbJ+3vxdss14PTlPJMHJ/N4EKODJV7y+S4dXEfEzSs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8TU-000000001xM-32HX;
	Mon, 14 Dec 2026 16:00:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd8TS-000000001x6-3E43
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:00:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=c6//MMOjby40si+SPv34ZANM9CM4HyUR7xO01xLQNAo=; b=Ooyl2tvkiGg3kVcVY4z66LrYx5
 0rgYh2o4/vnEI+/7cq4pSnsC5KX15OKLFcCyNp1o3ss75QNdh8UN275oAlX87+NojJF35/ODOxwNU
 WynFaKbZJjG31r/U8dKKBnviXrCNgT0FLEOqBm0KlBILKkRGwFjxypajCBE+ELxC9yqw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=c6//MMOjby40si+SPv34ZANM9CM4HyUR7xO01xLQNAo=; b=FUv6zh1RQkaFz15XIEyJHTa9Pe
 T1cWRr+YMiU/2BZDQNWSFAG5ETE34hGt7yHyBBsnDPY8HDsiQ3XEOYnG+w1AiEMg/M+usT6hIn2A4
 VvvAgjlLqe4ndxwDws3GAuo0riPFa2zA6dNe2F9gttz1ymjfjLSpmpvvJf/PZkZDImuM=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8TQ-000000006VO-3PNj for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:00:26 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so2297002f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797264018; x=1797868818; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=c6//MMOjby40si+SPv34ZANM9CM4HyUR7xO01xLQNAo=;
 b=SKs1vlvI2iSqjMu4HKrN14ZaFrg5lD7tlE2/5WiyHUG2z8vgLdceM0R4QAsvfTKreb
 LBm0A53s371D3c9sdExmVP5GikTn/aj4Xre60orjdr+XKt2zL01QSwKcUPHePQ/wB/QI
 4GuRR8lSqxUiSQ3v8c3zZqoCMwu/hasI3hEuq507v2Xn08iXWeCZjWIMYAxvny0xIuOR
 lpk74IXvo2iHJ3somO7FOMdI27W7ondv++i1mUY5sR5AFEjgbldbKyTnnSEEC8uOcrsu
 C7LhjlWRYtQlOhIACP9ShrgHfB9JOzFyMeHk3o79iHgMKROAk3+DNsDRiW/FRKFKcfzf
 rB1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264018; x=1797868818;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c6//MMOjby40si+SPv34ZANM9CM4HyUR7xO01xLQNAo=;
 b=I6P1V/S8hHQ30NKU9owyXi8Nq/yoHIkIiADx5piqbB/e0fFyNJda3uoymqHgr5jgeX
 wgLXck2yMpt3vDq8Cm+2xhN4Nj2EEMT1oKDJOZjf2LuBJvFXs75RNQAWCW4Fiy7zxHqZ
 +X/VIsTlE7KRAZZBq2VevAuoypI6G+jkb+WFCo1pGYiiWZwL5rRhLbgicJ5iy2qkUrKo
 Kgnx6NyC2YZdWfQxEB8BcIwdNjTafoncGjn7pXXdO41vIu57HXXgFM9L+pgIFC1I/cOe
 YvkOwnJNavJlTTDpotw505N+GDq8a6gzb+HPrKaFxRt6GeIFhGPUZgGx/7Uj1S66yf2R
 QEDw==
X-Gm-Message-State: AB4q+uH+XMJXHUB8YI6YIbXtI3ZEs6hHJFJL+T4tCj/e7QkQYt1H7AOs
 hNUn5YnOs2oPgFa5U0mFAMeofVAIu6Xgqhq7JYwvChBlQVZ34ZeoH3bKy9/LllZpbBdQII1jhRM
 STsB7P++Mr0KNyqQt+qlYIvapIV++y+s1LrrjgjAvkMpkl5g79IOIFhdLLJ/HVn5yfATK
X-Gm-Gg: AZFdTZcGHY6YfBEY91z90FXF7vuXcU0ibOOqgQL4Bl0icet0OY0jHtL1IqNNdgnS5W/
 0kQMF8F8wHvG46LXqyGZJ3wIkSxLBDQImBZYWmC1a9CjWI4BUl+VmtI9x30b0B5sXr1WtYi9uOP
 vRtRxMk/3veerUWMyBMjwqaaGfip3jgWmvUNpySfQ1LizyPcU7ssxrO+EYuHxQU+fZqxt8IHZ4f
 scQZyTxhhjNdUepSrL8DETQ+QZF7geaunYjp2o6/8BUi3/y5pX/jd6sldC1huk0rIoMlVXyrpAI
 9xJwM3CoVAKF4e8bCUecnQMtKUtLNSktvxQRgXQxJWhalQ6MSHR1zzaTSFGZuiRTxzaAFJn7zzZ
 VuCckkvkMfrqI5Zdmf3bpCzYlzgkXw09R2oEJPnOOfSHHyLrthSAJ3ZxnGodd/x8Z9A21+Vdup+
 kjlZ5AuGnPb3T9DTCOe4rFKapQmRqBaGZvEyhfP1OAI5Ym6k53LWOSXRT5tdGL6YshGEbD4Cxai
 cw/UZsIgsJe2iiKjn2yYQ34vgYfgkOTFfJFpA7TT5IaumGPwWRdz9Z4NssrQVuT0BctpXGpZAzY
 z9OMaRd8ZH84izyI1dq7RrkYMixhCCZXqcrFEZBIW8h/xsDNEK94U3sjqj78wD+OJ0Q1TqD/7QD
 CqtVJPcxgRQ11Wb+3NPPV+QsYs2BeArNWHBS98tazAX2mbZ7acS6L7LKmrG22cgIWndmFAocorq
 P5YU8JakxAP0ej90XBRVv9N/A=
X-Received: by 2002:a05:6000:200e:b0:4b8:5ccc:eed7 with SMTP id
 ffacd0b85a97d-4e558fd7cedmr12477978f8f.51.1797264017704; 
 Mon, 14 Dec 2026 08:00:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e873ca1ed7sm1848388f8f.19.2026.12.14.08.00.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:00:17 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:00:16 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ic704eb660cacf26d0489df1f4fa05372e69554cd
X-Gerrit-Change-Number: 2428
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2428?usp=email>
X-Gerrit-Commit: 2d3a8158240f226f3b152d44dd50995d51724ee1
References: <gerrit.1797264015000.Ic704eb660cacf26d0489df1f4fa05372e69554cd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MDE1MDAwLkljNzA0ZWI2NjBjYWNmMjZkMDQ4OWRmMWY0ZmEwNTM3MmU2OTU1NGNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <87fa078d98e36e06dbba66549f3d1faa7c4ab04e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd8TQ-000000006VO-3PNj
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Fix sign conversion
 warnings in GCC 16 ASAN build
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9056721995832738478=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9056721995832738478==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4DsIhg8sE5k="; charset=UTF-8

--4DsIhg8sE5k=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2428?usp=3Demail

to review the following change=2E
=


Change subject: Fix sign conversion warnings in GCC 16 ASAN build
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Fix sign conversion=
 warnings in GCC 16 ASAN build

- proto: simplify code in ip_checksum()=2E
=
  Remove unnecessary operations and add a final cast
  in case the compiler=
 decides to upgrade to int at
  any point=2E
- ssl_verify_openssl: Ensure u=
nsigned operation=2E

Reported-by: Aravind O R <aravindor@gmail=2Ecom>
Chan=
ge-Id: Ic704eb660cacf26d0489df1f4fa05372e69554cd
Signed-off-by: Frank Licht=
enheld <frank@lichtenheld=2Ecom>
---
M src/openvpn/proto=2Ec
M src/openvpn/=
ssl_verify_openssl=2Ec
2 files changed, 6 insertions(+), 6 deletions(-)



=
  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/28/2428/=
1

diff --git a/src/openvpn/proto=2Ec b/src/openvpn/proto=2Ec
index a2b07df=
=2E=2E53b0467 100644
--- a/src/openvpn/proto=2Ec
+++ b/src/openvpn/proto=2E=
c
@@ -120,7 +120,7 @@
             const uint8_t *src_addr, const uint8_t *=
dest_addr, const int proto)
 {
     uint32_t sum =3D 0;
-    int addr_len =
=3D (af =3D=3D AF_INET) ? 4 : 16;
+    const int addr_len =3D (af =3D=3D AF=
_INET) ? 4 : 16;
 
     /*
      * make 16 bit words out of every two adjac=
ent 8 bit words and  */
@@ -128,8 +128,8 @@
      */
     for (int i =3D 0;=
 i < len_payload; i +=3D 2)
     {
-        sum +=3D (uint16_t)(((payload[i=
] << 8) & 0xFF00)
-                          + ((i + 1 < len_payload) ? (pa=
yload[i + 1] & 0xFF) : 0));
+        const uint8_t next_byte =3D (i + 1 < l=
en_payload) ? payload[i + 1] : 0;
+        sum +=3D (uint16_t)((payload[i] =
<< 8) + next_byte);
     }
 
     /*
@@ -138,11 +138,11 @@
      */
     fo=
r (int i =3D 0; i < addr_len; i +=3D 2)
     {
-        sum +=3D (uint16_t)=
((src_addr[i] << 8) & 0xFF00) + (src_addr[i + 1] & 0xFF);
+        sum +=3D=
 (uint16_t)((src_addr[i] << 8) + src_addr[i + 1]);
     }
     for (int i =
=3D 0; i < addr_len; i +=3D 2)
     {
-        sum +=3D (uint16_t)((dest_ad=
dr[i] << 8) & 0xFF00) + (dest_addr[i + 1] & 0xFF);
+        sum +=3D (uint1=
6_t)((dest_addr[i] << 8) + dest_addr[i + 1]);
     }
 
     /* the length o=
f the payload */
diff --git a/src/openvpn/ssl_verify_openssl=2Ec b/src/open=
vpn/ssl_verify_openssl=2Ec
index bb5d26d=2E=2Eb5821ec 100644
--- a/src/open=
vpn/ssl_verify_openssl=2Ec
+++ b/src/openvpn/ssl_verify_openssl=2Ec
@@ -769=
,7 +769,7 @@
     {
         if (ASN1_BIT_STRING_get_bit(ku, i))
         {=

-            nku |=3D 1 << (7 - i);
+            nku |=3D 1u << (7 - i);
 =
        }
     }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2428?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: Ic704eb660cacf26d0489df1f4fa05372e69554cd
Gerrit-Change-Number: 2428
Gerr=
it-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn=
-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>

--4DsIhg8sE5k=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">Fix sign conversion warnings in GCC 16 ASAN build<br><br>-=
 proto: simplify code in ip_checksum()=2E<br>  Remove unnecessary operation=
s and add a final cast<br>  in case the compiler decides to upgrade to int =
at<br>  any point=2E<br>- ssl_verify_openssl: Ensure unsigned operation=2E<=
br><br>Reported-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>Change-Id:=
 Ic704eb660cacf26d0489df1f4fa05372e69554cd<br>Signed-off-by: Frank Lichtenh=
eld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/proto=2Ec<br>M =
src/openvpn/ssl_verify_openssl=2Ec<br>2 files changed, 6 insertions(+), 6 d=
eletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/28/2428/1</pre><pre style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/pro=
to=2Ec b/src/openvpn/proto=2Ec</span><br><span>index a2b07df=2E=2E53b0467 1=
00644</span><br><span>--- a/src/openvpn/proto=2Ec</span><br><span>+++ b/src=
/openvpn/proto=2Ec</span><br><span>@@ -120,7 +120,7 @@</span><br><span>    =
         const uint8_t *src_addr, const uint8_t *dest_addr, const int proto=
)</span><br><span> {</span><br><span>     uint32_t sum =3D 0;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    int addr_len =3D (af =3D=3D AF_=
INET) ? 4 : 16;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const int addr_len =3D (af =3D=3D AF_INET) ? 4 : 16;</span><br><span> </spa=
n><br><span>     /*</span><br><span>      * make 16 bit words out of every =
two adjacent 8 bit words and  */</span><br><span>@@ -128,8 +128,8 @@</span>=
<br><span>      */</span><br><span>     for (int i =3D 0; i &lt; len_payloa=
d; i +=3D 2)</span><br><span>     {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        sum +=3D (uint16_t)(((payload[i] &lt;&lt; 8) &amp; 0x=
FF00)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
          + ((i + 1 &lt; len_payload) ? (payload[i + 1] &amp; 0xFF) : 0));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const uint8_=
t next_byte =3D (i + 1 &lt; len_payload) ? payload[i + 1] : 0;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        sum +=3D (uint16_t)((pay=
load[i] &lt;&lt; 8) + next_byte);</span><br><span>     }</span><br><span> <=
/span><br><span>     /*</span><br><span>@@ -138,11 +138,11 @@</span><br><sp=
an>      */</span><br><span>     for (int i =3D 0; i &lt; addr_len; i +=3D =
2)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        sum +=3D (uint16_t)((src_addr[i] &lt;&lt; 8) &amp; 0xFF00) + (s=
rc_addr[i + 1] &amp; 0xFF);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        sum +=3D (uint16_t)((src_addr[i] &lt;&lt; 8) + src_addr[i +=
 1]);</span><br><span>     }</span><br><span>     for (int i =3D 0; i &lt; =
addr_len; i +=3D 2)</span><br><span>     {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        sum +=3D (uint16_t)((dest_addr[i] &lt;&lt; 8) =
&amp; 0xFF00) + (dest_addr[i + 1] &amp; 0xFF);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        sum +=3D (uint16_t)((dest_addr[i] &lt;&l=
t; 8) + dest_addr[i + 1]);</span><br><span>     }</span><br><span> </span><=
br><span>     /* the length of the payload */</span><br><span>diff --git a/=
src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec</sp=
an><br><span>index bb5d26d=2E=2Eb5821ec 100644</span><br><span>--- a/src/op=
envpn/ssl_verify_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify_o=
penssl=2Ec</span><br><span>@@ -769,7 +769,7 @@</span><br><span>     {</span=
><br><span>         if (ASN1_BIT_STRING_get_bit(ku, i))</span><br><span>   =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            nk=
u |=3D 1 &lt;&lt; (7 - i);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            nku |=3D 1u &lt;&lt; (7 - i);</span><br><span>         }=
</span><br><span>     }</span><br></pre><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428?usp=3Demail">change 2428</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:non=
e"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bran=
ch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ic704eb660=
cacf26d0489df1f4fa05372e69554cd </div>
<div style=3D"display:none"> Gerrit-=
Change-Number: 2428 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 =
</div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;fra=
nk@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--4DsIhg8sE5k=--


--===============9056721995832738478==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9056721995832738478==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9056721995832738478==--

