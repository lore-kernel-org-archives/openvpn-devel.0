Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05677606A339
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=J2jppDnJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZKArN9kq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mLyB9gcx;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=E7/LypoC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fFPCOZKTPTp3pdu+E9zz/+JXsowexgi/i7AZ63hvSpA=; b=J2jppDnJPoW4YDU9m5QQSrECIV
	173prwVcyM8Iib71ZSdw+CJsPzjmYSA74N3h9wlUz3IV+IYiNTpgH98pMOqsNC0UXRN8wuIoh+0ef
	OaOcUKkkVJHWxRvhesAHlLbv9WxJu2NOiCMYoZQDR6sQofZ2i4snTAlGvWFIzGgKED04=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeTp7-000000003zY-1t80;
	Fri, 18 Dec 2026 09:00:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeTp5-000000003zL-41F1
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:00:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=boR44EiWZtTPEQw/VkcUlpD8dD6HitLi7AHcVF1XsuY=; b=ZKArN9kq+iJNGvvIWlfAh+SMBn
 0uiO3YH5HWMjhbLXjgaQT1EUkFNMFSY4JcAydafp6qWuvYJTDnZZtgvA0NyTkkEu6+Nw51Vbf2UDH
 ZAV12UZvFjsT5cuGHurH3O/5qLD0PUqUBO9k9nvW7Btm1DvzXds6t6Zc6dwoJOTlI8YE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=boR44EiWZtTPEQw/VkcUlpD8dD6HitLi7AHcVF1XsuY=; b=mLyB9gcxFET/Q0cfqsDQns3GqM
 VdNk1Ced500FNng6bFFkolZr2PJTP+5JC17ZvE5wwbOaTNwu/C/vhZAckZuA+NHftY+wgy35PRCLw
 PMsLVmoKLzD+/fvcv1vJkJfvTsjb+zfFg6n2QjhNneLepkI51Ecu2wn6VYAIQNyVQ3Zs=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeTp1-000000000Hw-1G0E for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:00:19 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ecbcb9b17fso766939f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 01:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797584409; x=1798189209; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=boR44EiWZtTPEQw/VkcUlpD8dD6HitLi7AHcVF1XsuY=;
 b=E7/LypoCN11f4EGm5b0NqrBD4JMuzflPg8r/2PmwQelmWRcO72p5PsV/PnI1fdtbiD
 EmbXhaknZxYErHeq5CsqcJujaxRmzaymjIlTdC/2oz00htVwOV5Ic07tQ8lOgmrfGyMQ
 /HQaf+h3t9Bi5bDwT2SgAU44l33VQ/hmJtN9vOJCWBHZAV0SE8SWPAJl4Hr0FAOKF8pJ
 Sw5XQQ2H00T30ROXVTMc9/xsfr5xi1c7teLXbkezktgq3l5p60EQuCi7BQwLvUfFxYQf
 oUc6bw7VZ3jyR2FRn89/p7WMI3QRKFmJ43tUL/0eJ9gK5sgG0n2hYJkGDyXJmGou0y5n
 CL/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584409; x=1798189209;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=boR44EiWZtTPEQw/VkcUlpD8dD6HitLi7AHcVF1XsuY=;
 b=ES//gD9nGDwtXJe/auQJCPD9qWmz38POiuMWR3+XBb8zJJgbhe4Lso/GSY9MK/Ra1G
 9ui+tX4FhqO6BSWq7Y438lSups39EoEh/Fky9Cbq3iW5gtGCYvXippQiwbMABil9ky+J
 wkRoWV5u/nxvZ3V4VnEVTTixXtL/FvHTBc+Svs07tmI/hyaNqSENxOdJsWneRDKftHvs
 VnCSYZVbYQPBDvydN6WYdY+ovKu6Rtp6i1muUzgCCYFx1MGECNxtSUACis/8tWTr5map
 mmyOdVOEbsv2FWtB/8zlGZ9LK1oPPC+joU4KRu1e5W8AUr5x5C1viKJTGrO8ULmUFoJB
 +yvQ==
X-Gm-Message-State: AB4q+uFtemq7VvDFLug7RJ8vKnnFeHNM2A7b3Pyk/Dbqw+p8ikk+d30s
 6MCARJ7VGnZLG/tM4zgTBQ3B+427jlCJ/xJxKZ20h3WRqdXNd9DVWGP0DxKvW7U00vkNVFfh8Iq
 8qp0rMt//4zmGbc9p8CueR1TgRI932Ys6gHeR5wy2C/Aj/GWUg/QMe33lNJK08YyLKwEX3vcMWJ
 aQEGexDg==
X-Gm-Gg: AZFdTZdqYObY30hCVTmMx51Bsk64VeIjp55LCRZrEM3gjCImfVwSXx0urDfSalF7jQ0
 1LrTZOACNwdGVThH0YLAU+miHnTHAWfmOeA/04KOxe3RkWgiUNo8ej6Vcq+5hgg02xdmCFLqIPB
 deyvc966sVOG9/YSndW2oVZid0F7pM2va05J+3FrIW8yS1NtlJjYvvFConRzHSkP6ZAOhygQ+y+
 X6JGosKUDQavoazLHWE65J0143c+rcubp3C+R8U0+X9bpoeRmOWob4hvDYfsgMEdXeSiGEeK1la
 fr/WxASeDRSq4TtbTnClGMSLr2+lEUOHVGFacCCTqHjfvqn8IkLiJMFVzm61+ExBdkbaZ/Keoc/
 P0Xszypz0bqwUoGl6gXypUTVTjDid9Wpof0I71TF6km+bSH3wKQ7wYsOUIXyxpsiJYK+KihkiHU
 wY1i4z2ee8Y9vUP38Uz1/gp7RnBw+2J71kWBedh/XyTSa6rdmGQcWeq0PUeQ8gLlharUuKmU8+R
 YCsPGIJiR25FO5XdA3XhBpNegCaQWOWKV06mEXGreADyqPQqxx4e32gjaysuNglcXL31eojU/Wp
 3BbaKAqXAFQkzIyFwf9nE7u6fB4BNIWeRq+7hLUjr7Spm0ws5uKDmhKkEqAfGU6RXZ1Lqig9Cid
 zTL7DbuTCo3vdix+x+TPwmbKHv9lchGrnahHMFYKdsrvc8ZmPN16sTVDiqb9gymI4Nlxdlmk+CB
 uPqnzfTyCi1ZERbhKu6pI0aTwpM0CO18goPJjeHA==
X-Received: by 2002:a05:6000:3112:b0:4eb:b895:f01c with SMTP id
 ffacd0b85a97d-4ed71b4b86amr1772979f8f.53.1797584408373; 
 Fri, 18 Dec 2026 01:00:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm17623065f8f.31.2026.12.18.01.00.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:00:08 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 09:00:06 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic704eb660cacf26d0489df1f4fa05372e69554cd
X-Gerrit-Change-Number: 2428
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2428?usp=email>
X-Gerrit-Commit: a83300a0bab444045192f69e5e5555ade2cb775e
In-Reply-To: <gerrit.1797264015000.Ic704eb660cacf26d0489df1f4fa05372e69554cd@gerrit.openvpn.net>
References: <gerrit.1797264015000.Ic704eb660cacf26d0489df1f4fa05372e69554cd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MDE1MDAwLkljNzA0ZWI2NjBjYWNmMjZkMDQ4OWRmMWY0ZmEwNTM3MmU2OTU1NGNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e5c4be90d5b79f811a0ef54e38112d5605aee630-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeTp1-000000000Hw-1G0E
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4950699013918859236=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4950699013918859236==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="whqIonJTVcw="; charset=UTF-8

--whqIonJTVcw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
428?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: Fix sign conversion =
warnings in GCC 16 ASAN build
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

Fix sign conversion warnings in GCC 16 ASAN build

- proto=
: simplify code in ip_checksum()=2E
  Remove unnecessary operations and add=
 a final cast
  in case the compiler decides to upgrade to int at
  any poi=
nt=2E
- ssl_verify_openssl: Ensure unsigned operation=2E

Reported-by: Arav=
ind O R <aravindor@gmail=2Ecom>
Change-Id: Ic704eb660cacf26d0489df1f4fa0537=
2e69554cd
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-=
by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2428
Message-Id: <20261215201144=2E9245-1-gert@gree=
nie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=
=2Esourceforge=2Enet/msg42727=2Ehtml
Signed-off-by: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
---
M src/openvpn/proto=2Ec
M src/openvpn/ssl_verify_openss=
l=2Ec
2 files changed, 6 insertions(+), 6 deletions(-)


  git pull ssh://g=
errit=2Eopenvpn=2Enet:29418/openvpn refs/changes/28/2428/2

diff --git a/sr=
c/openvpn/proto=2Ec b/src/openvpn/proto=2Ec
index a2b07df=2E=2E53b0467 1006=
44
--- a/src/openvpn/proto=2Ec
+++ b/src/openvpn/proto=2Ec
@@ -120,7 +120,7=
 @@
             const uint8_t *src_addr, const uint8_t *dest_addr, const i=
nt proto)
 {
     uint32_t sum =3D 0;
-    int addr_len =3D (af =3D=3D AF_I=
NET) ? 4 : 16;
+    const int addr_len =3D (af =3D=3D AF_INET) ? 4 : 16;
 
=
     /*
      * make 16 bit words out of every two adjacent 8 bit words and=
  */
@@ -128,8 +128,8 @@
      */
     for (int i =3D 0; i < len_payload; i=
 +=3D 2)
     {
-        sum +=3D (uint16_t)(((payload[i] << 8) & 0xFF00)
-=
                          + ((i + 1 < len_payload) ? (payload[i + 1] & 0xFF=
) : 0));
+        const uint8_t next_byte =3D (i + 1 < len_payload) ? paylo=
ad[i + 1] : 0;
+        sum +=3D (uint16_t)((payload[i] << 8) + next_byte);=

     }
 
     /*
@@ -138,11 +138,11 @@
      */
     for (int i =3D 0; i <=
 addr_len; i +=3D 2)
     {
-        sum +=3D (uint16_t)((src_addr[i] << 8)=
 & 0xFF00) + (src_addr[i + 1] & 0xFF);
+        sum +=3D (uint16_t)((src_ad=
dr[i] << 8) + src_addr[i + 1]);
     }
     for (int i =3D 0; i < addr_len;=
 i +=3D 2)
     {
-        sum +=3D (uint16_t)((dest_addr[i] << 8) & 0xFF00=
) + (dest_addr[i + 1] & 0xFF);
+        sum +=3D (uint16_t)((dest_addr[i] <=
< 8) + dest_addr[i + 1]);
     }
 
     /* the length of the payload */
dif=
f --git a/src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify_opens=
sl=2Ec
index 718680b=2E=2Ed8db59e 100644
--- a/src/openvpn/ssl_verify_opens=
sl=2Ec
+++ b/src/openvpn/ssl_verify_openssl=2Ec
@@ -746,7 +746,7 @@
     {
=
         if (ASN1_BIT_STRING_get_bit(ku, i))
         {
-            nku |=
=3D 1 << (7 - i);
+            nku |=3D 1u << (7 - i);
         }
     }
 
=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic704eb660cacf2=
6d0489df1f4fa05372e69554cd
Gerrit-Change-Number: 2428
Gerrit-PatchSet: 2
Ge=
rrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>

--whqIonJTVcw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2428?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">Fix sign conversion warnings in GCC 16 ASAN build<br><br>- proto: simpl=
ify code in ip_checksum()=2E<br>  Remove unnecessary operations and add a f=
inal cast<br>  in case the compiler decides to upgrade to int at<br>  any p=
oint=2E<br>- ssl_verify_openssl: Ensure unsigned operation=2E<br><br>Report=
ed-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>Change-Id: Ic704eb660ca=
cf26d0489df1f4fa05372e69554cd<br>Signed-off-by: Frank Lichtenheld &lt;frank=
@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eo=
rg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2428<br>Me=
ssage-Id: &lt;20261215201144=2E9245-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: h=
ttps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg=
42727=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;=
<br>---<br>M src/openvpn/proto=2Ec<br>M src/openvpn/ssl_verify_openssl=2Ec<=
br>2 files changed, 6 insertions(+), 6 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/28/242=
8/2</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/proto=2Ec b/src/openvpn/proto=2Ec</spa=
n><br><span>index a2b07df=2E=2E53b0467 100644</span><br><span>--- a/src/ope=
nvpn/proto=2Ec</span><br><span>+++ b/src/openvpn/proto=2Ec</span><br><span>=
@@ -120,7 +120,7 @@</span><br><span>             const uint8_t *src_addr, c=
onst uint8_t *dest_addr, const int proto)</span><br><span> {</span><br><spa=
n>     uint32_t sum =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    int addr_len =3D (af =3D=3D AF_INET) ? 4 : 16;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const int addr_len =3D (af =3D=3D A=
F_INET) ? 4 : 16;</span><br><span> </span><br><span>     /*</span><br><span=
>      * make 16 bit words out of every two adjacent 8 bit words and  */</s=
pan><br><span>@@ -128,8 +128,8 @@</span><br><span>      */</span><br><span>=
     for (int i =3D 0; i &lt; len_payload; i +=3D 2)</span><br><span>     {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        sum +=3D (uin=
t16_t)(((payload[i] &lt;&lt; 8) &amp; 0xFF00)</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                          + ((i + 1 &lt; len_payloa=
d) ? (payload[i + 1] &amp; 0xFF) : 0));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        const uint8_t next_byte =3D (i + 1 &lt; len_pay=
load) ? payload[i + 1] : 0;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        sum +=3D (uint16_t)((payload[i] &lt;&lt; 8) + next_byte);</=
span><br><span>     }</span><br><span> </span><br><span>     /*</span><br><=
span>@@ -138,11 +138,11 @@</span><br><span>      */</span><br><span>     fo=
r (int i =3D 0; i &lt; addr_len; i +=3D 2)</span><br><span>     {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        sum +=3D (uint16_t)((sr=
c_addr[i] &lt;&lt; 8) &amp; 0xFF00) + (src_addr[i + 1] &amp; 0xFF);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        sum +=3D (uint16_t)=
((src_addr[i] &lt;&lt; 8) + src_addr[i + 1]);</span><br><span>     }</span>=
<br><span>     for (int i =3D 0; i &lt; addr_len; i +=3D 2)</span><br><span=
>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        sum +=
=3D (uint16_t)((dest_addr[i] &lt;&lt; 8) &amp; 0xFF00) + (dest_addr[i + 1] =
&amp; 0xFF);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 sum +=3D (uint16_t)((dest_addr[i] &lt;&lt; 8) + dest_addr[i + 1]);</span><=
br><span>     }</span><br><span> </span><br><span>     /* the length of the=
 payload */</span><br><span>diff --git a/src/openvpn/ssl_verify_openssl=2Ec=
 b/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>index 718680b=2E=2Ed8=
db59e 100644</span><br><span>--- a/src/openvpn/ssl_verify_openssl=2Ec</span=
><br><span>+++ b/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>@@ -746=
,7 +746,7 @@</span><br><span>     {</span><br><span>         if (ASN1_BIT_S=
TRING_get_bit(ku, i))</span><br><span>         {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-            nku |=3D 1 &lt;&lt; (7 - i);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            nku |=3D 1u &lt=
;&lt; (7 - i);</span><br><span>         }</span><br><span>     }</span><br>=
</pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2428?usp=3Demail">change 2428</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2428?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: Ic704eb660cacf26d0489df1f4fa05372e69554cd=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2428 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--whqIonJTVcw=--


--===============4950699013918859236==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4950699013918859236==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4950699013918859236==--

