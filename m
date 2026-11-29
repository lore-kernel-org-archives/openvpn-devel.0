Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77121606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 18:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZUEOIsUR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UaU2etxG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MLay0Q10;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=A1s2dZnU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=5ITQ8ntyJRpAyqWdUfoyhY9LHeKloEkMLo2eRh/+yCg=; b=ZUEOIsUR+69dBahZN0Xw6blGNt
	kI6sTdC3ZCQ/QPVmZHfj+FARDq0l/szrLxyIfpJRWHMNP4WjftBgAkzA8uV1FELxCUEvm/bSi78Dv
	ZzyE6n6ehqxLfzT+o599F5hn7x/Cb5pZQUO1ej15x6md7YUbx9h6hFrE7ij+vgmjsXAY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXjwZ-000000005BA-3drG;
	Sun, 29 Nov 2026 18:48:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXjwY-000000005B4-1vNH
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 18:48:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=adWaauLQ/x1+iZGMkmf7RrDb9tM09p9dHEOJBDOKhzE=; b=UaU2etxGwNy9Z2rUSCpL1UKqdn
 qo1KYw7b75uyXn6oXkTUW3l2rrpIwEU+qAsycUGqAnHX4j7mgcnYKr7oatKZ+a1KeczHhTkWeIz0H
 66HlmUDUrXsj9grpG5vbXN9IrDhogzVmHO9klEk+hfcVhDBOxRmavzaEpgPzo8cqyDeE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=adWaauLQ/x1+iZGMkmf7RrDb9tM09p9dHEOJBDOKhzE=; b=MLay0Q10eluDlmmf4jE0ipD7JS
 yWRmnJSRzzjkejP62mXFYqG3MEflo7cQaierokmQHzmDUfBMM5ykvr5Q/tsoRSH5DVkEobGLlgQP0
 f40152iazSjaNouSuSH2dCIV4U0izSjFOAEwn96zomWcUZDrUntjca2A9M1sGgfX0Wmc=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXjwX-000000005iI-1GLu for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 18:48:10 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so8353086f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 10:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795978083; x=1796582883; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=adWaauLQ/x1+iZGMkmf7RrDb9tM09p9dHEOJBDOKhzE=;
 b=A1s2dZnUuwpIr8s9u2NJ56tE8KgLNWslX+s2jzwaOrEOezLHZZvV8SsJtB+KQBkl0K
 qT1OGjQz3Rt3SPJ6Ps/rg7sG/ehUb8iDBNPnI+J8pW3zCMcq8YDmbbRqKfTCi+6JbeMN
 x7Ufu18TmWM+T3/kN4D2YgoLPJuyvDzh2oB90LmdbLDa98g0JOf9Oy+m9gh1tuaVPvkA
 gwsX8MXySQAIaFx6giGbuTpRqqgNv8AUjbR3t3hyun/6cPuHsWmb7gmz8wTqxtNBm7IH
 Z7yHBQMRu0pNXEKu/KhgLBTdMxHJQCqpoVla7VJhKuAv2tnIl82RV1i97s8Rp2xU0ViA
 wEqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795978083; x=1796582883;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=adWaauLQ/x1+iZGMkmf7RrDb9tM09p9dHEOJBDOKhzE=;
 b=i+6LdTiJ0ANNP1IgyQcoeUntgSWy4zYeTcJflolObzMEjBLrQRh0Lg7ma9HRyKmLKm
 Q1qbtFCRSVZQln33WAXLitbTW40YZv4d4AgStRqKxDyKy1D1lAM8b/L6evd6hLkdmjaH
 RL0SZEMhOI0lbQtlgufTfr9j4gVhjwUyUeMK/1mQnwKSSo68rFUehKZGYzmxosSPl5yx
 rGNgvU4vs75FI/Urlfvg8Gb4h4rn99hDInb0AEo5TzSd6lXm0ZVaJEvQmFc+gn6gvh9P
 01qk2//kfqYbHn165WSWuQDrVAfeP1zaP5rYGAk7UOVrOPeawf0XFdrq1ynptr9SKe3J
 k4yw==
X-Gm-Message-State: APuU4Z8MUd5weuE7m4VRVERC9BOiO6cRC8M4cuS18y1Qa7mLv2tw/FHi
 CAp/Bqj+knN7VdmnYdnplh7Z/n2T+EC+nzU34Y+w8+AlodFgZSckJvckbAYGSsGxZatAQDMUW/r
 KvZZMoFTb90Uo91jTKtiXbxl9BHWDOmbi2hhQbqT7MoWZlNeuSDwQgDHsMBCxI/iJCv8jUUu1gm
 4jGsHing==
X-Gm-Gg: AZFdTZdVNJAKBXsvh+NtXgBkZOP9eSFhpmA3DhrC+lIWPOTTsI+oLIecvUxtqdse51W
 kXI/rLrVEYiEYyK6HVgwBVxcAztufn+1fml2pjfi5OYpf9E7JtOeiYOarXL70pdsDIfP0hRnI66
 oIPr3bhEOuBiD6fQ/2Cdx4rw6Gmo8gd7Tu6H5gkvs/iztEVUXt8b7/1pzjFNNFtJnERtjEj21k5
 V1Hi80GGMEQ6LwE+o/zKJiElelqF0V6nIs+RVzgRiYa3fjdgEaWz/6kLvNrvsQkhqTk8v+zNHhF
 gCq7aFTsVGs4BjZCW3XgUBNafzQrPV63TX86G1AoUHvQmnbyB0jBQR06l2zvtMtIeNcOt/SZ7+o
 gA5qVCHsLP0tsrk3K3sGsOFIG75Slr3M/Ej1PUlUmlWKsnV+bZbJH3WeuNbWEbKJTQn0PaY3x/D
 ERxKSJiLUcPf00PJwqWpVZwXRO+ZnBrk+Yz0ZZc6xDQGLEFHej85i0AniOwYPXcQI2rVOAS97WO
 01/MN0YV7u19yofE0g0l15EplcqxOiqtmrNUt/noS+MbKeP6yRI6nB2HiBg9qEAFZRVUk5YWpPV
 cxn7gkvI5ByKQ91yj5DIeR0LGYShYJyMhIn8YPqr5zlyedlIIp4kW2NLy/vzCRi5Aqs7byhRKID
 NT3QxOQHjNY5L1s0fQuJ4gww5vXIMQsvwSqIXRWJ63rOn4xYCz31LuDWfWjLDDAIdi07rmZRThD
 46cAdcb6708kbEBGo=
X-Received: by 2002:a05:6000:4381:b0:4a6:ed6f:7a6d with SMTP id
 ffacd0b85a97d-4abb1d93c3emr65517714f8f.28.1795978082529; 
 Sun, 29 Nov 2026 10:48:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm65645189f8f.59.2026.11.29.10.48.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 10:48:02 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 18:48:01 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d
X-Gerrit-Change-Number: 2371
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2371?usp=email>
X-Gerrit-Commit: 7e67d8075f38350f928a8d9772adcbd9326db2fd
References: <gerrit.1795978080000.Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc4MDgwMDAwLklhN2ExYjE2NDgxMGM5MzA0YzcyZDFmZTJhZTY2YjJmYTlhNWFkZTJkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a037c4f316e439b1265be5c8d6be2eb830d72821-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXjwX-000000005iI-1GLu
Subject: [Openvpn-devel] [M] Change in openvpn[master]: options: share the
 plain --dns server lookup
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
Content-Type: multipart/mixed; boundary="===============2656314507937802756=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2656314507937802756==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="T/w+mtRYVIA="; charset=UTF-8

--T/w+mtRYVIA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2371?usp=3Demail

to review the following change=2E
=


Change subject: options: share the plain --dns server lookup
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options: share the plain =
--dns server lookup

tuntap_options_postprocess_dns() and dhcp_options_post=
process_dns() had
identical loops to find the first server without a non-pl=
ain transport,
DNSSEC or a non-standard port=2E Move them to first_plain_dn=
s_server()=2E

Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d
Signed-=
off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src/openvpn/options=
=2Ec
1 file changed, 56 insertions(+), 65 deletions(-)



  git pull ssh://=
gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/71/2371/1

diff --git a/s=
rc/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 1e0b4d8=2E=2E24f4680=
 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -272=
7,6 +2727,35 @@
     }
 }
 
+/**
+ * Return the first server that needs no =
more than plain DNS on port 53,
+ * or NULL if there is none=2E
+ */
+stati=
c const struct dns_server *
+first_plain_dns_server(const struct dns_server=
 *s)
+{
+    for (; s; s =3D s->next)
+    {
+        bool non_standard_ser=
ver_port =3D false;
+        for (size_t i =3D 0; i < s->addr_count; ++i)
+=
        {
+            if (s->addr[i]=2Eport && s->addr[i]=2Eport !=3D 53)
=
+            {
+                non_standard_server_port =3D true;
+       =
         break;
+            }
+        }
+        if ((s->transport && s->=
transport !=3D DNS_TRANSPORT_PLAIN)
+            || (s->dnssec && s->dnssec=
 !=3D DNS_SECURITY_NO) || non_standard_server_port)
+        {
+           =
 /* Skip servers requiring unsupported config to be set */
+            con=
tinue;
+        }
+        return s;
+    }
+    return NULL;
+}
+
 #if def=
ined(_WIN32) || defined(TARGET_ANDROID)
 /**
  * @brief Postprocess DNS rel=
ated settings
@@ -2793,49 +2822,30 @@
     tt->dns_len =3D 0;
     tt->dns6=
_len =3D 0;
 
-    const struct dns_server *s =3D dns->servers;
-    while =
(s)
+    const struct dns_server *s =3D first_plain_dns_server(dns->servers=
);
+    if (s)
     {
-        bool non_standard_server_port =3D false;
+  =
      bool overflow =3D false;
         for (size_t i =3D 0; i < s->addr_co=
unt; ++i)
         {
-            if (s->addr[i]=2Eport && s->addr[i]=2Epor=
t !=3D 53)
+            if (s->addr[i]=2Efamily =3D=3D AF_INET && tt->dns_l=
en + 1 < N_DHCP_ADDR)
             {
-                non_standard_server_p=
ort =3D true;
-                break;
+                tt->dns[tt->dns_len+=
+] =3D ntohl(s->addr[i]=2Ein=2Ea4=2Es_addr);
+            }
+            el=
se if (tt->dns6_len + 1 < N_DHCP_ADDR)
+            {
+                tt->=
dns6[tt->dns6_len++] =3D s->addr[i]=2Ein=2Ea6;
+            }
+            =
else
+            {
+                overflow =3D true;
             }
    =
     }
-        if ((s->transport && s->transport !=3D DNS_TRANSPORT_PLAIN)=

-            || (s->dnssec && s->dnssec !=3D DNS_SECURITY_NO) || non_stand=
ard_server_port)
+        if (overflow)
         {
-            /* Skip ser=
vers requiring unsupported config to be set */
-            s =3D s->next;
=
+            msg(M_WARN, "WARNING: couldn't copy all --dns server addresses=
 to TUN/TAP");
         }
-        else
-        {
-            bool overfl=
ow =3D false;
-            for (size_t i =3D 0; i < s->addr_count; ++i)
-  =
          {
-                if (s->addr[i]=2Efamily =3D=3D AF_INET && tt->=
dns_len + 1 < N_DHCP_ADDR)
-                {
-                    tt->dns[=
tt->dns_len++] =3D ntohl(s->addr[i]=2Ein=2Ea4=2Es_addr);
-                }=

-                else if (tt->dns6_len + 1 < N_DHCP_ADDR)
-               =
 {
-                    tt->dns6[tt->dns6_len++] =3D s->addr[i]=2Ein=2Ea6;
=
-                }
-                else
-                {
-              =
      overflow =3D true;
-                }
-            }
-            if =
(overflow)
-            {
-                msg(M_WARN, "WARNING: couldn't c=
opy all --dns server addresses to TUN/TAP");
-            }
-            tt=
->dhcp_options |=3D DHCP_OPTIONS_DHCP_OPTIONAL;
-            return;
-     =
   }
+        tt->dhcp_options |=3D DHCP_OPTIONS_DHCP_OPTIONAL;
     }
 }
 =

@@ -2948,43 +2958,24 @@
             d =3D d->next;
         }
 
-        =
const struct dns_server *s =3D dns->servers;
-        while (s)
+        co=
nst struct dns_server *s =3D first_plain_dns_server(dns->servers);
+       =
 if (s)
         {
-            bool non_standard_server_port =3D false;
  =
           for (size_t i =3D 0; i < s->addr_count; ++i)
             {
-   =
             if (s->addr[i]=2Eport && s->addr[i]=2Eport !=3D 53)
+         =
       const char *option;
+                const char *value;
+           =
     if (s->addr[i]=2Efamily =3D=3D AF_INET)
                 {
-          =
          non_standard_server_port =3D true;
-                    break;
+ =
                   option =3D "DNS";
+                    value =3D print_i=
n_addr_t(s->addr[i]=2Ein=2Ea4=2Es_addr, IA_NET_ORDER, &gc);
               =
  }
-            }
-            if ((s->transport && s->transport !=3D DNS_=
TRANSPORT_PLAIN)
-                || (s->dnssec && s->dnssec !=3D DNS_SECUR=
ITY_NO) || non_standard_server_port)
-            {
-                /* Ski=
p servers requiring unsupported config to be set */
-                s =3D =
s->next;
-            }
-            else
-            {
-                f=
or (size_t i =3D 0; i < s->addr_count; ++i)
+                else
         =
        {
-                    const char *option;
-                    con=
st char *value;
-                    if (s->addr[i]=2Efamily =3D=3D AF_INET=
)
-                    {
-                        option =3D "DNS";
-      =
                  value =3D print_in_addr_t(s->addr[i]=2Ein=2Ea4=2Es_addr, =
IA_NET_ORDER, &gc);
-                    }
-                    else
-     =
               {
-                        option =3D "DNS6";
-             =
           value =3D print_in6_addr(s->addr[i]=2Ein=2Ea6, 0, &gc);
-       =
             }
-                    setenv_foreign_option(o, option, value,=
 es);
+                    option =3D "DNS6";
+                    value =
=3D print_in6_addr(s->addr[i]=2Ein=2Ea6, 0, &gc);
                 }
-     =
           break;
+                setenv_foreign_option(o, option, value, =
es);
             }
         }
     }

-- 
To view, visit https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2371?usp=3Demail
To unsubscribe, or for help writ=
ing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=


Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: mast=
er
Gerrit-Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d
Gerrit-Chang=
e-Number: 2371
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit=
-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--T/w+mtRYVIA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">options: share the plain --dns server lookup<br><br>tun=
tap_options_postprocess_dns() and dhcp_options_postprocess_dns() had<br>ide=
ntical loops to find the first server without a non-plain transport,<br>DNS=
SEC or a non-standard port=2E Move them to first_plain_dns_server()=2E<br><=
br>Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d<br>Signed-off-by: R=
azvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/option=
s=2Ec<br>1 file changed, 56 insertions(+), 65 deletions(-)<br><br></pre><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes=
/71/2371/1</pre><pre style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;"><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/optio=
ns=2Ec</span><br><span>index 1e0b4d8=2E=2E24f4680 100644</span><br><span>--=
- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</=
span><br><span>@@ -2727,6 +2727,35 @@</span><br><span>     }</span><br><spa=
n> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Return the=
 first server that needs no more than plain DNS on port 53,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * or NULL if there is none=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static const struct dns_server *</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+first_plain_dns_server(cons=
t struct dns_server *s)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (; s; =
s =3D s-&gt;next)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        bool non=
_standard_server_port =3D false;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        for (size_t i =3D 0; i &lt; s-&gt;addr_count; ++i)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            if (s-&gt;addr[i]=2Ep=
ort &amp;&amp; s-&gt;addr[i]=2Eport !=3D 53)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                non_standard_server_port =3D true;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                break;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if ((s-&gt;transport &amp;&amp=
; s-&gt;transport !=3D DNS_TRANSPORT_PLAIN)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            || (s-&gt;dnssec &amp;&amp; s-&gt;dnsse=
c !=3D DNS_SECURITY_NO) || non_standard_server_port)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            /* Skip servers requiring unsupported c=
onfig to be set */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        r=
eturn s;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    return NULL;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span> #if defined(_WIN32) || defin=
ed(TARGET_ANDROID)</span><br><span> /**</span><br><span>  * @brief Postproc=
ess DNS related settings</span><br><span>@@ -2793,49 +2822,30 @@</span><br>=
<span>     tt-&gt;dns_len =3D 0;</span><br><span>     tt-&gt;dns6_len =3D 0=
;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  const struct dns_server *s =3D dns-&gt;servers;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    while (s)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const struct dns_server *s =3D first_plain_dns_se=
rver(dns-&gt;servers);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    if (s)</span><br><span>     {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        bool non_standard_server_port =3D false;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        bool overflow =3D false=
;</span><br><span>         for (size_t i =3D 0; i &lt; s-&gt;addr_count; ++=
i)</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            if (s-&gt;addr[i]=2Eport &amp;&amp; s-&gt;addr[i]=2Epor=
t !=3D 53)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   if (s-&gt;addr[i]=2Efamily =3D=3D AF_INET &amp;&amp; tt-&gt;dns_len + 1 =
&lt; N_DHCP_ADDR)</span><br><span>             {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                non_standard_server_port =3D tru=
e;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                bre=
ak;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
tt-&gt;dns[tt-&gt;dns_len++] =3D ntohl(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            else if (tt-&gt=
;dns6_len + 1 &lt; N_DHCP_ADDR)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                tt-&gt;dns6[tt-&gt;dns6_len++] =3D s-&gt;addr[i]=2Ein=
=2Ea6;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            else</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                overflow =3D=
 true;</span><br><span>             }</span><br><span>         }</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        if ((s-&gt;transport &am=
p;&amp; s-&gt;transport !=3D DNS_TRANSPORT_PLAIN)</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-            || (s-&gt;dnssec &amp;&amp; s-&gt;d=
nssec !=3D DNS_SECURITY_NO) || non_standard_server_port)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (overflow)</span><br><span>=
         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 /* Skip servers requiring unsupported config to be set */</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            s =3D s-&gt;next;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN, &quo=
t;WARNING: couldn&#39;t copy all --dns server addresses to TUN/TAP&quot;);<=
/span><br><span>         }</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            bool=
 overflow =3D false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           for (size_t i =3D 0; i &lt; s-&gt;addr_count; ++i)</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                if (s-&gt;addr[i]=2Efamily =
=3D=3D AF_INET &amp;&amp; tt-&gt;dns_len + 1 &lt; N_DHCP_ADDR)</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-                {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                    tt-&gt;dns[tt-&gt;=
dns_len++] =3D ntohl(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-                }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                else if (tt-&gt;dns6_len + =
1 &lt; N_DHCP_ADDR)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
              {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
              tt-&gt;dns6[tt-&gt;dns6_len++] =3D s-&gt;addr[i]=2Ein=2Ea6;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                }</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                else</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                    overflow =3D=
 true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
 }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            }</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (overflow)</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                msg(M_WARN, &qu=
ot;WARNING: couldn&#39;t copy all --dns server addresses to TUN/TAP&quot;);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-            tt-&gt;dhcp_optio=
ns |=3D DHCP_OPTIONS_DHCP_OPTIONAL;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            return;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        tt-&gt;dhcp_options |=3D DHCP_OPTIONS_DHCP_OPTIONAL;</span><br><s=
pan>     }</span><br><span> }</span><br><span> </span><br><span>@@ -2948,43=
 +2958,24 @@</span><br><span>             d =3D d-&gt;next;</span><br><span=
>         }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        const struct dns_server *s =3D dns-&gt;servers;</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        while (s)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        const struct dns_server *s =
=3D first_plain_dns_server(dns-&gt;servers);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        if (s)</span><br><span>         {</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-            bool non_standard_=
server_port =3D false;</span><br><span>             for (size_t i =3D 0; i =
&lt; s-&gt;addr_count; ++i)</span><br><span>             {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                if (s-&gt;addr[i]=2Epo=
rt &amp;&amp; s-&gt;addr[i]=2Eport !=3D 53)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                const char *option;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                const char *value;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                if (=
s-&gt;addr[i]=2Efamily =3D=3D AF_INET)</span><br><span>                 {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                    non=
_standard_server_port =3D true;</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-                    break;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                    option =3D &quot;DNS&quot;;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                    value =3D =
print_in_addr_t(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr, IA_NET_ORDER, &amp;gc);</=
span><br><span>                 }</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-            if ((s-&gt;transport &amp;&amp; s-&gt;transport !=3D DNS_TR=
ANSPORT_PLAIN)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
         || (s-&gt;dnssec &amp;&amp; s-&gt;dnssec !=3D DNS_SECURITY_NO) || =
non_standard_server_port)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-            {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
            /* Skip servers requiring unsupported config to be set */</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                s =3D s-&gt=
;next;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            }</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            else</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-                for (size_t i =3D 0;=
 i &lt; s-&gt;addr_count; ++i)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                else</span><br><span>                 {</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-                    const char=
 *option;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
        const char *value;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                    if (s-&gt;addr[i]=2Efamily =3D=3D AF_INET)</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                    {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                        optio=
n =3D &quot;DNS&quot;;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                        value =3D print_in_addr_t(s-&gt;addr[i]=2Ein=2Ea4=
=2Es_addr, IA_NET_ORDER, &amp;gc);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                    }</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                    else</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                    {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                        option =3D &quot;DNS6&quot;;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                        valu=
e =3D print_in6_addr(s-&gt;addr[i]=2Ein=2Ea6, 0, &amp;gc);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                    }</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                    setenv_foreign_opt=
ion(o, option, value, es);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                    option =3D &quot;DNS6&quot;;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                    value =3D print_in6=
_addr(s-&gt;addr[i]=2Ein=2Ea6, 0, &amp;gc);</span><br><span>               =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                br=
eak;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 setenv_foreign_option(o, option, value, es);</span><br><span>             =
}</span><br><span>         }</span><br><span>     }</span><br></pre><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371?usp=
=3Demail">change 2371</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2371?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2371 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--T/w+mtRYVIA=--


--===============2656314507937802756==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2656314507937802756==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2656314507937802756==--

