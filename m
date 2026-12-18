Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061E8606A33D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HogBuQuH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Xi4WlAFc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YSdFL297;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fv8IoBv1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LRqFaxvlDttITM3beHM0/NlB6a+H6/JDOt5pDxmkqu8=; b=HogBuQuHWZ/zfZ8G2kV+652ZKD
	UzwtUTgmxDUPSmt6Ba43l80F/lGDXJJSEi3+1wNDH+Xbj6uCbAcb8Xi0C2EqceFu+y2G3EErDLBre
	7dFDUNJgGThgbpIIXhtKCDIZV7YnGmdLh4vh++1Q29kf8s3zk8vEUNxn5fU3ZBML1qdc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeTp4-0000000052F-3wkb;
	Fri, 18 Dec 2026 09:00:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeTp3-0000000051d-3MYb
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:00:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/5yptnMwAQR36sEN4vAkmF03Bge434mHSN7nyJuK81s=; b=Xi4WlAFcJq0lPRcbhkVhqXZaGZ
 TYfc7vt5ee+bLBY7ZKTBX1ysCRAfvjDPtcWIiY61HKq/gc65XbK7s0PiuWvczUQR11/LWUYsSQ9TP
 1JeCy47KXkRudSCfklZaj3HPxK/ZhdE+qZIb9IC74SRnrObBsxpADFFIq4GI04SxeJKc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/5yptnMwAQR36sEN4vAkmF03Bge434mHSN7nyJuK81s=; b=YSdFL297eCS5qTGkkYz2yFpUeQ
 xc6AjVu1202QghOL8Sl3pYKamhNj0X4/qk1s0FCK3gbGT7v97765gbvj7BjDKwpthFOhIy7Dud95s
 Ed4vC3xQKWNfrQEuTfdJcsxk+W6EJr/bJ5E735FlpMi1eB8muiQdr3URUKY1kvePrW9M=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeTp2-000000006yc-1N0f for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:00:17 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso817812f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 01:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797584410; x=1798189210; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/5yptnMwAQR36sEN4vAkmF03Bge434mHSN7nyJuK81s=;
 b=fv8IoBv1iTvbyewb4LxDGG21cBmZl9VYQcSucsyCkRnIgjq7pa+VN4J3xXPGxyzx5V
 AyM0TQPj0nWnINRt/9YJ68AHzZ0SN+AJfd3Z84OBms2ewlrlz10RCXEKJ8CBP0qUyXBI
 reUtKujBWrB/mFexL4+vaanpJVWJCURkYq7lThYdBUOQvO2JhVEVzPE2PkmBZZBF1XGD
 5/MZ/9Kc0HGr567IZ5m2aSuZw/nuhgnlIyR45sgbvQJs2zsBDBV4K/Kk9zJMGWNjW5iH
 66kOK5Qi2Eb9D7ww6J3/bdEc0zhZyR/OgNi/agbbYkOId3x20JaaLzavIvJXwLwSrN4n
 rQGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584410; x=1798189210;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/5yptnMwAQR36sEN4vAkmF03Bge434mHSN7nyJuK81s=;
 b=QzwDIw94PdMFpADas1mxBD7fVPZnC+y73uYYYqnSmDr07qwr77dbk8nxXCgi/rClda
 tWR1lrPu6wFCZDBzoS5vqJqKS+r3GumpLq+kOLaWyJoThP5wTrR+sxta/Mo0VBki7OTa
 tEKUY/yElsgLjlHTC8RC3KfCYPisnAS4fZWxIbULa7VG/mamJx4AtSuQ+IECL2QggLYh
 LmtarcfWp44WjF+SdMyq1UDz1rcOjWg0KrHyQoHRlMBXqB3tljC1fmubobX/cotsS8iW
 SE1SMstcSaAqOsNrPGKpiTnu+XrkjUsFgxu/oNO4zYaT550H78+rUi2IsyJES/1/mAxN
 8+PA==
X-Forwarded-Encrypted: i=1;
 AL+hErEPcwi69AZanaltH4LmNeKhtA91Ern6XOOg2TU4z5Djo9oSGSxwDH/2N39ymCKEG5oqYnpoHVjBak2FQsuv@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGmcDI2ioSz+DXD/LBjzd8nNP22299bWnbqq1VYruRaNiK5ug7M
 H+M2EIthw5CIaYkAZ+c646LrblfyAogs+hEF1tni6wastS0k6aL5k9mzvfBiClsWsBo6tMnFnBF
 5QIibT3rl5hnIPMz5kFZL5GwowiLnlRHKKFEp4bjaSW1ZwoFDpxW2fHn5rcu2yLCx8rkd
X-Gm-Gg: AZFdTZdf3GE6oAGQ9Mf84nmXwW7tP9Pf+SzCMyyVquTEBXP8Mbi86F5kaPLZAujok+q
 Y6d1n19MGLWZCjEa9/FNgtwUvDX6NyRkofQ6NueNHBZllWTF5dz+kqCMwkfn8NyXGXO9OIVwXgA
 e/WXhW+p7qbKCYBGfbMLaXnws+fLi6llFNreRs+UI6nyD77+6msg5uK82ng8oVStmfhviDEUNrG
 mr2ztwB4Wn30QOjLVwumYHcN15qyGfsNvtVzOqAAEXYqo1a+MZAF/pTsjHCSXUbwxacgABoP5N4
 qoYE3nrBnqkIAiqv7+vNNQJOotg+r6CHc+VWdwISfzlGKwtAxQetP2efnGdXRFNZ8emS9Ay0Drf
 tEWx0uGcKBwHHNgeK5cg1k9OFmU0myZ5I+3D5bcp0VsUUzE4JhvQfmhIyFrb16o41GW71u9rjK9
 yCWkwl3x/nuxiIPEGGM9JJXmnzqAsJ9VntnImg64I0jRZFAYKz0A4q0MELHJdocOqXO+d80PMrf
 DE2T3H/ihu5luPFdqa6WCLoirMfOzNyANmImqQ7/oAh1CmkDn8Yg/8FhCUwnLCyWEDrQsQueGLn
 xYixt8nP4OCDyJqzb8LJjXWY4QW0iQjYGmrRv3DeVx3G6/8tLEw1boxLveKcJ4BbULeKynHB5ip
 AMMDGVzsqemACaXLrWECg7ahCfR+oUls133pPVyk/h9fGhl5r3Ou7v0jYwnJzu2Fv4OMoSfGTp5
 xzLc6q8Rfa4M+UMpCEgyhzjylhbOlrtPik4nM6ng==
X-Received: by 2002:a05:600c:4e13:b0:4bd:a1a5:d500 with SMTP id
 5b1f17b1804b1-4bda1a5d669mr61042915e9.21.1797584409359; 
 Fri, 18 Dec 2026 01:00:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7ec72sm346588505e9.2.2026.12.18.01.00.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:00:08 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 09:00:08 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic704eb660cacf26d0489df1f4fa05372e69554cd
X-Gerrit-Change-Number: 2428
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2428?usp=email>
X-Gerrit-Commit: a83300a0bab444045192f69e5e5555ade2cb775e
In-Reply-To: <gerrit.1797264015000.Ic704eb660cacf26d0489df1f4fa05372e69554cd@gerrit.openvpn.net>
References: <gerrit.1797264015000.Ic704eb660cacf26d0489df1f4fa05372e69554cd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MDE1MDAwLkljNzA0ZWI2NjBjYWNmMjZkMDQ4OWRmMWY0ZmEwNTM3MmU2OTU1NGNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e5c4be90d5b79f811a0ef54e38112d5605aee630-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeTp2-000000006yc-1N0f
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8415544796924243210=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8415544796924243210==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RabHt4BBFGQ="; charset=UTF-8

--RabHt4BBFGQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2428?usp=3Demail )

Change subject: Fix sign conversion warning=
s in GCC 16 ASAN build
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

Fix sign conversion warnings in GCC 16 ASAN build

- proto: simp=
lify code in ip_checksum()=2E
  Remove unnecessary operations and add a fin=
al cast
  in case the compiler decides to upgrade to int at
  any point=2E
=
- ssl_verify_openssl: Ensure unsigned operation=2E

Reported-by: Aravind O =
R <aravindor@gmail=2Ecom>
Change-Id: Ic704eb660cacf26d0489df1f4fa05372e6955=
4cd
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Ra=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2428
Message-Id: <20261215201144=2E9245-1-gert@greenie=
=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42727=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/openvpn/proto=2Ec
M src/openvpn/ssl_verify_openssl=
=2Ec
2 files changed, 6 insertions(+), 6 deletions(-)




diff --git a/src/=
openvpn/proto=2Ec b/src/openvpn/proto=2Ec
index a2b07df=2E=2E53b0467 100644=

--- a/src/openvpn/proto=2Ec
+++ b/src/openvpn/proto=2Ec
@@ -120,7 +120,7 @=
@
             const uint8_t *src_addr, const uint8_t *dest_addr, const int=
 proto)
 {
     uint32_t sum =3D 0;
-    int addr_len =3D (af =3D=3D AF_INE=
T) ? 4 : 16;
+    const int addr_len =3D (af =3D=3D AF_INET) ? 4 : 16;
 
  =
   /*
      * make 16 bit words out of every two adjacent 8 bit words and  =
*/
@@ -128,8 +128,8 @@
      */
     for (int i =3D 0; i < len_payload; i +=
=3D 2)
     {
-        sum +=3D (uint16_t)(((payload[i] << 8) & 0xFF00)
-  =
                        + ((i + 1 < len_payload) ? (payload[i + 1] & 0xFF) =
: 0));
+        const uint8_t next_byte =3D (i + 1 < len_payload) ? payload=
[i + 1] : 0;
+        sum +=3D (uint16_t)((payload[i] << 8) + next_byte);
 =
    }
 
     /*
@@ -138,11 +138,11 @@
      */
     for (int i =3D 0; i < a=
ddr_len; i +=3D 2)
     {
-        sum +=3D (uint16_t)((src_addr[i] << 8) &=
 0xFF00) + (src_addr[i + 1] & 0xFF);
+        sum +=3D (uint16_t)((src_addr=
[i] << 8) + src_addr[i + 1]);
     }
     for (int i =3D 0; i < addr_len; i=
 +=3D 2)
     {
-        sum +=3D (uint16_t)((dest_addr[i] << 8) & 0xFF00) =
+ (dest_addr[i + 1] & 0xFF);
+        sum +=3D (uint16_t)((dest_addr[i] << =
8) + dest_addr[i + 1]);
     }
 
     /* the length of the payload */
diff =
--git a/src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify_openssl=
=2Ec
index 718680b=2E=2Ed8db59e 100644
--- a/src/openvpn/ssl_verify_openssl=
=2Ec
+++ b/src/openvpn/ssl_verify_openssl=2Ec
@@ -746,7 +746,7 @@
     {
  =
       if (ASN1_BIT_STRING_get_bit(ku, i))
         {
-            nku |=3D=
 1 << (7 - i);
+            nku |=3D 1u << (7 - i);
         }
     }
 

--=
 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428?usp=3Demai=
l
To unsubscribe, or for help writing mail filters, visit https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Proje=
ct: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic704eb660cacf26d0489df=
1f4fa05372e69554cd
Gerrit-Change-Number: 2428
Gerrit-PatchSet: 2
Gerrit-Own=
er: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefo=
rge=2Enet>

--RabHt4BBFGQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2428?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Fix sign conversion warnings in GC=
C 16 ASAN build<br><br>- proto: simplify code in ip_checksum()=2E<br>  Remo=
ve unnecessary operations and add a final cast<br>  in case the compiler de=
cides to upgrade to int at<br>  any point=2E<br>- ssl_verify_openssl: Ensur=
e unsigned operation=2E<br><br>Reported-by: Aravind O R &lt;aravindor@gmail=
=2Ecom&gt;<br>Change-Id: Ic704eb660cacf26d0489df1f4fa05372e69554cd<br>Signe=
d-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Ra=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2428<br>Message-Id: &lt;20261215201144=2E9245-=
1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/open=
vpn-devel@lists=2Esourceforge=2Enet/msg42727=2Ehtml<br>Signed-off-by: Gert =
Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/proto=2Ec<b=
r>M src/openvpn/ssl_verify_openssl=2Ec<br>2 files changed, 6 insertions(+),=
 6 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/src/openvpn/proto=2Ec b/src/o=
penvpn/proto=2Ec</span><br><span>index a2b07df=2E=2E53b0467 100644</span><b=
r><span>--- a/src/openvpn/proto=2Ec</span><br><span>+++ b/src/openvpn/proto=
=2Ec</span><br><span>@@ -120,7 +120,7 @@</span><br><span>             const=
 uint8_t *src_addr, const uint8_t *dest_addr, const int proto)</span><br><s=
pan> {</span><br><span>     uint32_t sum =3D 0;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    int addr_len =3D (af =3D=3D AF_INET) ? 4 : 16=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const int addr=
_len =3D (af =3D=3D AF_INET) ? 4 : 16;</span><br><span> </span><br><span>  =
   /*</span><br><span>      * make 16 bit words out of every two adjacent 8=
 bit words and  */</span><br><span>@@ -128,8 +128,8 @@</span><br><span>    =
  */</span><br><span>     for (int i =3D 0; i &lt; len_payload; i +=3D 2)</=
span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        sum +=3D (uint16_t)(((payload[i] &lt;&lt; 8) &amp; 0xFF00)</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-                          + ((=
i + 1 &lt; len_payload) ? (payload[i + 1] &amp; 0xFF) : 0));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        const uint8_t next_byte =
=3D (i + 1 &lt; len_payload) ? payload[i + 1] : 0;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        sum +=3D (uint16_t)((payload[i] &lt;=
&lt; 8) + next_byte);</span><br><span>     }</span><br><span> </span><br><s=
pan>     /*</span><br><span>@@ -138,11 +138,11 @@</span><br><span>      */<=
/span><br><span>     for (int i =3D 0; i &lt; addr_len; i +=3D 2)</span><br=
><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
sum +=3D (uint16_t)((src_addr[i] &lt;&lt; 8) &amp; 0xFF00) + (src_addr[i + =
1] &amp; 0xFF);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    sum +=3D (uint16_t)((src_addr[i] &lt;&lt; 8) + src_addr[i + 1]);</span>=
<br><span>     }</span><br><span>     for (int i =3D 0; i &lt; addr_len; i =
+=3D 2)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        sum +=3D (uint16_t)((dest_addr[i] &lt;&lt; 8) &amp; 0xFF00=
) + (dest_addr[i + 1] &amp; 0xFF);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        sum +=3D (uint16_t)((dest_addr[i] &lt;&lt; 8) + dest=
_addr[i + 1]);</span><br><span>     }</span><br><span> </span><br><span>   =
  /* the length of the payload */</span><br><span>diff --git a/src/openvpn/=
ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec</span><br><span=
>index 718680b=2E=2Ed8db59e 100644</span><br><span>--- a/src/openvpn/ssl_ve=
rify_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify_openssl=2Ec</=
span><br><span>@@ -746,7 +746,7 @@</span><br><span>     {</span><br><span> =
        if (ASN1_BIT_STRING_get_bit(ku, i))</span><br><span>         {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            nku |=3D 1 &lt=
;&lt; (7 - i);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       nku |=3D 1u &lt;&lt; (7 - i);</span><br><span>         }</span><br><=
span>     }</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2428?usp=3Demail">change 2428</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: Ic704eb660cacf26d0489df=
1f4fa05372e69554cd </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2428 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenhel=
d=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>

</body></html>
--RabHt4BBFGQ=--


--===============8415544796924243210==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8415544796924243210==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8415544796924243210==--

