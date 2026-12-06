Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9620606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=E4Z+kapT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UGM8QZob;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EwmcyyFn;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NAyGmnvy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ridplIMPVbGrFIFRtFJauprZQHiH9VPeRQbzqfcbNOk=; b=E4Z+kapTv0JQekh2Jo6xbGnREd
	gf3qEJktWsUgeuBSwMYkh8HOJ8bzMFUvA5+bEfjdF36f+81jS2HTbQuhVVSExY7jhuIpyBOnoQjmG
	xX8woVhMN2UXokBK8WCU6XgFxYIpAQvSfhgQhg9oJ6lH7r9vWd3hu2z9YnwVH39RMin4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaDZZ-000000005Ss-2C5K;
	Sun, 06 Dec 2026 14:50:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaDZY-000000005Sm-24Py
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:50:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jxgs7lCyyYCSFRnM/tyu7ssFELxZmVe1cngl++MzkHk=; b=UGM8QZob4abvY8l+GhxFjkaOmh
 blMvy9W/cjWv0ssw4z8Rft4VXdTc5dy9ETH2NnuUsOx7Mrlwt/hWDZCy06xI9s38kOScjIaMPaPF6
 l3bjmhysdidzsBmzN340b12AflSUBAcIR08D4U5B2cIvKh4aISzYBA8oYB/LTW7XVuV0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jxgs7lCyyYCSFRnM/tyu7ssFELxZmVe1cngl++MzkHk=; b=EwmcyyFngk9IjARfRDUJhoACwn
 aYAoeRCjFLZdzzIZkHhyONtQt9KEpXijT0Q/xFqLxoiRrxpZl2RE8KO9lFbmYVJmnCNWivitRnuGQ
 lYPpeCfTV48d19/+4LtxpFW3qI/R+ThZmw4QEaIk+WoM8U+rllkLPtj7NWfQ97MswDbE=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaDZX-000000005Qj-1Ck1 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:50:40 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so21918285e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 06:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796568633; x=1797173433; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jxgs7lCyyYCSFRnM/tyu7ssFELxZmVe1cngl++MzkHk=;
 b=NAyGmnvyuC7O1tZ2IATLmE/ETIulY+3aLrK1nVIwjqg0ultLD2+2osCf5c/83iXBGP
 6ucv7o8J9zpxL/qFycYx/L0NlRSMkxhOxtXo+z6jUUr8Tvmdp3KSMh+eBrhp/Q5HL375
 /VgH2dhVuiFCnjaJi8hGnEXLv/QNiw+KM4XiKBHoquDsk30jIbqlgCz5+pJ/dV/AiVHz
 hqk6XMuXoa9A1q9LJXA7adMEkRV2S5RRVSQofc2UFDyXzLYfIoplc8HnZNYGkeFCpcE+
 e0pn8HwKJFXfuCQiR3YgN6Gam+H7U8p2+3e6fe0eOEOhkY0ywfQfOOOQbPwDtUxWqwao
 56zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796568633; x=1797173433;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jxgs7lCyyYCSFRnM/tyu7ssFELxZmVe1cngl++MzkHk=;
 b=ZuTfffaFB1q+7lO5H7zuGQkE/sZ5jbx5NW5NZi+j6f+16kgRX3EoBi1DfL6DVTmP0v
 BOy2pJRdspdU4aSA1SAjYVYgSpa7qfu/KjfEGHUQlGEykp0NAZ4YpOtGdxgvzU9iFGKF
 Zfw6f2UqlsHPGBKoprweYuHJ6iXHiGca5XG57MSfLff6FxXKywAZcoEQPUGnG0UmaovX
 PkMmi/5rK5WrIa+hp4t0N59Zq1JtAEyyc44evsRDdsjsu3GoHtVEJ3Wu3u7e7vLzvzVY
 IarDTrHlXne2Y5WAJxOdfDaC8X6kf2JB1wGM8MMr4DCnZjyxb42inE3o2MrV2uAX3im7
 eB+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEPCybILSgkriKO3gprJTSQCsrRXO4AeM1X2XIim5Nym08I4kzOTbdIM6sE0M7DAxsusdz1JdgpIpsL0mug@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9jSWLV+QM1AB8gQIQ0m24TfOW8r8PqRShZjFlJxaJBdQBUkNug
 ipaNDX4RzvoPDAP+fRWjCJrcUoWUpwf6R/C18i5TgOOHOGo9q5jNXDhcww6hPTDAP5EYjo8rALE
 t3gynJaDu34CpJXMPRnKC69za8xiNKVzLre5uIdpP9dlssuzAdstiGCPqjgCqR7hh+ZqC
X-Gm-Gg: AZFdTZecH/MeecQFjpe0SoJ5B2gZ7v0HAIX/22mrMXRe7A3ogP1ntzBoSd76/H+N/fs
 0LzX1d7CkPDYQcGjtDLUew6PrJRgGIM8qoR+7o6lQcF4oMuby9aEwJvNWdd3ETB59X0Cc9Y59KI
 l+34QK5/3Bq3lYsfBJbsDHxe6umR1xO/MvA7ERYchsVjWaP/SEzcXvU59uU5sL6eblT2flRtdCx
 UX9dCjvyzSr90kQqg4um80CmOLaVzD49K343M9Wji++i0w2LAd3uHz7732wiAZybZzo6sNGx6Nv
 kD5vAqjavuN+IlW6W3AGMNyvdnxqbLIREWN/S24YJ8yml+1P8ciJs02GIVuzUpIaWOobzwE9ALS
 VEze08BnswuiOH1uPUNk5arCjQZLyFnopatmiZX0e6pv32Mb8h7MIPXFV6gm6UWv/EuqquPcIrt
 7CpW2tCVtDsivlq5LTQFAmnXWHKZn1BB0rNFarbk6xqBeEF/lUBt8sA+HdCWbPSceeQ0mUQ2S5d
 6TgRlw+vECsKxicUNbgt3PNYCrLTmwT5BtNjuJv9QHc8W8JJRal6VfdrgG+DseRRrgvwXwPtV5C
 b63QcbPCSxOa19K04zTWgkRRk7ELSLBmnqvQFZ/Cs5O9M5n0cS/vcxjvOfdUE4uyTARadqrK2wC
 BJLA8D1pUzkSL+FGAFlS2f+odBqBsXLTXuWZsItI6q4aZIm+srXCudZnF6wBfB9cLok0RlPqeAM
 m7IOpAG8Ll7IMY3A==
X-Received: by 2002:a05:600c:c163:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bbeb8d09d6mr178463875e9.31.1796568632507; 
 Sun, 06 Dec 2026 06:50:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm532531105e9.11.2026.12.06.06.50.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 06:50:32 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 14:50:31 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d
X-Gerrit-Change-Number: 2371
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2371?usp=email>
X-Gerrit-Commit: ad89a773cfae46b2ccbfdf088ef4d5742eec3ad4
In-Reply-To: <gerrit.1795978080000.Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d@gerrit.openvpn.net>
References: <gerrit.1795978080000.Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc4MDgwMDAwLklhN2ExYjE2NDgxMGM5MzA0YzcyZDFmZTJhZTY2YjJmYTlhNWFkZTJkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3b362ea95102cec93102e0a6440f25ee5089d978-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaDZX-000000005Qj-1Ck1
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3842368399410043115=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3842368399410043115==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="AX2ilh/h0pM="; charset=UTF-8

--AX2ilh/h0pM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2371?usp=3Demail )

Change subject: options: share the plain --=
dns server lookup
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

options: share the plain --dns server lookup

tuntap_options_postproce=
ss_dns() and dhcp_options_postprocess_dns() had
identical loops to find the=
 first server without a non-plain transport,
DNSSEC or a non-standard port=
=2E Move them to first_plain_dns_server()=2E

Change-Id: Ia7a1b164810c9304c=
72d1fe2ae66b2fa9a5ade2d
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Acked-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371
Message-Id: <20261130221645=2E27=
178-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvp=
n-devel@lists=2Esourceforge=2Enet/msg42292=2Ehtml
Signed-off-by: Gert Doeri=
ng <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/options=2Ec
1 file changed, =
56 insertions(+), 65 deletions(-)




diff --git a/src/openvpn/options=2Ec =
b/src/openvpn/options=2Ec
index 3491269=2E=2Ef3abd59 100644
--- a/src/openv=
pn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -2727,6 +2727,35 @@
     }
=
 }
 
+/**
+ * Return the first server that needs no more than plain DNS on =
port 53,
+ * or NULL if there is none=2E
+ */
+static const struct dns_serv=
er *
+first_plain_dns_server(const struct dns_server *s)
+{
+    for (; s; =
s =3D s->next)
+    {
+        bool non_standard_server_port =3D false;
+  =
      for (size_t i =3D 0; i < s->addr_count; ++i)
+        {
+            =
if (s->addr[i]=2Eport && s->addr[i]=2Eport !=3D 53)
+            {
+       =
         non_standard_server_port =3D true;
+                break;
+      =
      }
+        }
+        if ((s->transport && s->transport !=3D DNS_TRAN=
SPORT_PLAIN)
+            || (s->dnssec && s->dnssec !=3D DNS_SECURITY_NO) =
|| non_standard_server_port)
+        {
+            /* Skip servers requir=
ing unsupported config to be set */
+            continue;
+        }
+    =
    return s;
+    }
+    return NULL;
+}
+
 #if defined(_WIN32) || defined=
(TARGET_ANDROID)
 /**
  * @brief Postprocess DNS related settings
@@ -2793,=
49 +2822,30 @@
     tt->dns_len =3D 0;
     tt->dns6_len =3D 0;
 
-    cons=
t struct dns_server *s =3D dns->servers;
-    while (s)
+    const struct d=
ns_server *s =3D first_plain_dns_server(dns->servers);
+    if (s)
     {
-=
        bool non_standard_server_port =3D false;
+        bool overflow =3D=
 false;
         for (size_t i =3D 0; i < s->addr_count; ++i)
         {
- =
           if (s->addr[i]=2Eport && s->addr[i]=2Eport !=3D 53)
+           =
 if (s->addr[i]=2Efamily =3D=3D AF_INET && tt->dns_len + 1 < N_DHCP_ADDR)
 =
            {
-                non_standard_server_port =3D true;
-        =
        break;
+                tt->dns[tt->dns_len++] =3D ntohl(s->addr[i]=
=2Ein=2Ea4=2Es_addr);
+            }
+            else if (tt->dns6_len + 1=
 < N_DHCP_ADDR)
+            {
+                tt->dns6[tt->dns6_len++] =
=3D s->addr[i]=2Ein=2Ea6;
+            }
+            else
+            {
+=
                overflow =3D true;
             }
         }
-        if ((=
s->transport && s->transport !=3D DNS_TRANSPORT_PLAIN)
-            || (s->=
dnssec && s->dnssec !=3D DNS_SECURITY_NO) || non_standard_server_port)
+   =
     if (overflow)
         {
-            /* Skip servers requiring unsupp=
orted config to be set */
-            s =3D s->next;
+            msg(M_WA=
RN, "WARNING: couldn't copy all --dns server addresses to TUN/TAP");
      =
   }
-        else
-        {
-            bool overflow =3D false;
-      =
      for (size_t i =3D 0; i < s->addr_count; ++i)
-            {
-        =
        if (s->addr[i]=2Efamily =3D=3D AF_INET && tt->dns_len + 1 < N_DHCP_=
ADDR)
-                {
-                    tt->dns[tt->dns_len++] =3D nt=
ohl(s->addr[i]=2Ein=2Ea4=2Es_addr);
-                }
-                els=
e if (tt->dns6_len + 1 < N_DHCP_ADDR)
-                {
-                 =
   tt->dns6[tt->dns6_len++] =3D s->addr[i]=2Ein=2Ea6;
-                }
- =
               else
-                {
-                    overflow =3D tr=
ue;
-                }
-            }
-            if (overflow)
-         =
   {
-                msg(M_WARN, "WARNING: couldn't copy all --dns server =
addresses to TUN/TAP");
-            }
-            tt->dhcp_options |=3D D=
HCP_OPTIONS_DHCP_OPTIONAL;
-            return;
-        }
+        tt->dhc=
p_options |=3D DHCP_OPTIONS_DHCP_OPTIONAL;
     }
 }
 
@@ -2948,43 +2958,24=
 @@
             d =3D d->next;
         }
 
-        const struct dns_serv=
er *s =3D dns->servers;
-        while (s)
+        const struct dns_server=
 *s =3D first_plain_dns_server(dns->servers);
+        if (s)
         {
- =
           bool non_standard_server_port =3D false;
             for (size_=
t i =3D 0; i < s->addr_count; ++i)
             {
-                if (s->a=
ddr[i]=2Eport && s->addr[i]=2Eport !=3D 53)
+                const char *op=
tion;
+                const char *value;
+                if (s->addr[i]=
=2Efamily =3D=3D AF_INET)
                 {
-                    non_stand=
ard_server_port =3D true;
-                    break;
+                    =
option =3D "DNS";
+                    value =3D print_in_addr_t(s->addr[i]=
=2Ein=2Ea4=2Es_addr, IA_NET_ORDER, &gc);
                 }
-            }
=
-            if ((s->transport && s->transport !=3D DNS_TRANSPORT_PLAIN)
- =
               || (s->dnssec && s->dnssec !=3D DNS_SECURITY_NO) || non_stan=
dard_server_port)
-            {
-                /* Skip servers requiring=
 unsupported config to be set */
-                s =3D s->next;
-         =
   }
-            else
-            {
-                for (size_t i =3D 0;=
 i < s->addr_count; ++i)
+                else
                 {
-        =
            const char *option;
-                    const char *value;
-  =
                  if (s->addr[i]=2Efamily =3D=3D AF_INET)
-                =
    {
-                        option =3D "DNS";
-                        v=
alue =3D print_in_addr_t(s->addr[i]=2Ein=2Ea4=2Es_addr, IA_NET_ORDER, &gc);=

-                    }
-                    else
-                    {
- =
                       option =3D "DNS6";
-                        value =
=3D print_in6_addr(s->addr[i]=2Ein=2Ea6, 0, &gc);
-                    }
- =
                   setenv_foreign_option(o, option, value, es);
+          =
          option =3D "DNS6";
+                    value =3D print_in6_addr(=
s->addr[i]=2Ein=2Ea6, 0, &gc);
                 }
-                break;
+=
                setenv_foreign_option(o, option, value, es);
             }=

         }
     }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2371?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
a7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d
Gerrit-Change-Number: 2371
Gerrit-=
PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Fra=
nk Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>

--AX2ilh/h0pM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2371?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">options: share the plain --dns ser=
ver lookup<br><br>tuntap_options_postprocess_dns() and dhcp_options_postpro=
cess_dns() had<br>identical loops to find the first server without a non-pl=
ain transport,<br>DNSSEC or a non-standard port=2E Move them to first_plain=
_dns_server()=2E<br><br>Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2=
d<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-=
by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371<br>Message-Id: &lt;20261130221645=
=2E27178-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=
=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42292=2Ehtml<br>Signed-of=
f-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/=
options=2Ec<br>1 file changed, 56 insertions(+), 65 deletions(-)<br><br></p=
re>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span=
><br><span>index 3491269=2E=2Ef3abd59 100644</span><br><span>--- a/src/open=
vpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><sp=
an>@@ -2727,6 +2727,35 @@</span><br><span>     }</span><br><span> }</span><=
br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Return the first serve=
r that needs no more than plain DNS on port 53,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * or NULL if there is none=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+static const struct dns_server *</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+first_plain_dns_server(const struct dns=
_server *s)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    for (; s; s =3D s-&gt;=
next)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        bool non_standard_se=
rver_port =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        for (size_t i =3D 0; i &lt; s-&gt;addr_count; ++i)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            if (s-&gt;addr[i]=2Eport &amp;&am=
p; s-&gt;addr[i]=2Eport !=3D 53)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                non_standard_server_port =3D true;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                break;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        if ((s-&gt;transport &amp;&amp; s-&gt;tran=
sport !=3D DNS_TRANSPORT_PLAIN)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            || (s-&gt;dnssec &amp;&amp; s-&gt;dnssec !=3D DNS_S=
ECURITY_NO) || non_standard_server_port)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            /* Skip servers requiring unsupported config to be s=
et */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            co=
ntinue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        return s;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    return NULL;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span> #if defined(_WIN32) || defined(TARGET_AND=
ROID)</span><br><span> /**</span><br><span>  * @brief Postprocess DNS relat=
ed settings</span><br><span>@@ -2793,49 +2822,30 @@</span><br><span>     tt=
-&gt;dns_len =3D 0;</span><br><span>     tt-&gt;dns6_len =3D 0;</span><br><=
span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const struc=
t dns_server *s =3D dns-&gt;servers;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    while (s)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    const struct dns_server *s =3D first_plain_dns_server(dns-&gt;=
servers);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (s)=
</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        bool non_standard_server_port =3D false;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        bool overflow =3D false;</span><br><=
span>         for (size_t i =3D 0; i &lt; s-&gt;addr_count; ++i)</span><br>=
<span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       if (s-&gt;addr[i]=2Eport &amp;&amp; s-&gt;addr[i]=2Eport !=3D 53)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (s-&gt;=
addr[i]=2Efamily =3D=3D AF_INET &amp;&amp; tt-&gt;dns_len + 1 &lt; N_DHCP_A=
DDR)</span><br><span>             {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                non_standard_server_port =3D true;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                break;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                tt-&gt;dns[tt=
-&gt;dns_len++] =3D ntohl(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            else if (tt-&gt;dns6_len + 1=
 &lt; N_DHCP_ADDR)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
         tt-&gt;dns6[tt-&gt;dns6_len++] =3D s-&gt;addr[i]=2Ein=2Ea6;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            else</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                overflow =3D true;</span>=
<br><span>             }</span><br><span>         }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if ((s-&gt;transport &amp;&amp; s-&=
gt;transport !=3D DNS_TRANSPORT_PLAIN)</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            || (s-&gt;dnssec &amp;&amp; s-&gt;dnssec !=3D =
DNS_SECURITY_NO) || non_standard_server_port)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        if (overflow)</span><br><span>         {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-            /* Skip se=
rvers requiring unsupported config to be set */</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-            s =3D s-&gt;next;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;WARNING: =
couldn&#39;t copy all --dns server addresses to TUN/TAP&quot;);</span><br><=
span>         }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            bool overflow =
=3D false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 for (size_t i =3D 0; i &lt; s-&gt;addr_count; ++i)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                if (s-&gt;addr[i]=2Efamily =3D=3D A=
F_INET &amp;&amp; tt-&gt;dns_len + 1 &lt; N_DHCP_ADDR)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                    tt-&gt;dns[tt-&gt;dns_len+=
+] =3D ntohl(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                }</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                else if (tt-&gt;dns6_len + 1 &lt; N_D=
HCP_ADDR)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
    tt-&gt;dns6[tt-&gt;dns6_len++] =3D s-&gt;addr[i]=2Ein=2Ea6;</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                }</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                else</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                    overflow =3D true;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-                }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-            }</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            if (overflow)</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-                msg(M_WARN, &quot;WARNING=
: couldn&#39;t copy all --dns server addresses to TUN/TAP&quot;);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            }</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-            tt-&gt;dhcp_options |=3D DH=
CP_OPTIONS_DHCP_OPTIONAL;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-            return;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
tt-&gt;dhcp_options |=3D DHCP_OPTIONS_DHCP_OPTIONAL;</span><br><span>     }=
</span><br><span> }</span><br><span> </span><br><span>@@ -2948,43 +2958,24 =
@@</span><br><span>             d =3D d-&gt;next;</span><br><span>         =
}</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      const struct dns_server *s =3D dns-&gt;servers;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        while (s)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        const struct dns_server *s =3D first_=
plain_dns_server(dns-&gt;servers);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        if (s)</span><br><span>         {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-            bool non_standard_server_por=
t =3D false;</span><br><span>             for (size_t i =3D 0; i &lt; s-&gt=
;addr_count; ++i)</span><br><span>             {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                if (s-&gt;addr[i]=2Eport &amp;&a=
mp; s-&gt;addr[i]=2Eport !=3D 53)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                const char *option;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                const char *value;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                if (s-&gt;addr=
[i]=2Efamily =3D=3D AF_INET)</span><br><span>                 {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                    non_standard_=
server_port =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                    break;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                    option =3D &quot;DNS&quot;;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                    value =3D print_in_a=
ddr_t(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr, IA_NET_ORDER, &amp;gc);</span><br><=
span>                 }</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      if ((s-&gt;transport &amp;&amp; s-&gt;transport !=3D DNS_TRANSPORT_PL=
AIN)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                |=
| (s-&gt;dnssec &amp;&amp; s-&gt;dnssec !=3D DNS_SECURITY_NO) || non_standa=
rd_server_port)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
  /* Skip servers requiring unsupported config to be set */</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                s =3D s-&gt;next;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            }</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            else</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                for (size_t i =3D 0; i &lt; s-=
&gt;addr_count; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                else</span><br><span>                 {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-                    const char *option;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                    co=
nst char *value;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
               if (s-&gt;addr[i]=2Efamily =3D=3D AF_INET)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                    {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                        option =3D &quo=
t;DNS&quot;;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
               value =3D print_in_addr_t(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr, =
IA_NET_ORDER, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                    }</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                    else</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                    {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                        option =3D &quot;DNS6&quot;;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                        value =3D print=
_in6_addr(s-&gt;addr[i]=2Ein=2Ea6, 0, &amp;gc);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                    }</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                    setenv_foreign_option(o, opti=
on, value, es);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                option =3D &quot;DNS6&quot;;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                    value =3D print_in6_addr(s-&gt=
;addr[i]=2Ein=2Ea6, 0, &amp;gc);</span><br><span>                 }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                break;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                setenv_for=
eign_option(o, option, value, es);</span><br><span>             }</span><br=
><span>         }</span><br><span>     }</span><br></pre><p>To view, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371?usp=3Demail">cha=
nge 2371</a>=2E To unsubscribe, or for help writing mail filters, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div styl=
e=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:no=
ne"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Number: 2371 </div>
<div style=3D"display:none"> Ger=
rit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zv=
an Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@l=
ichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn=
-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></htm=
l>
--AX2ilh/h0pM=--


--===============3842368399410043115==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3842368399410043115==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3842368399410043115==--

