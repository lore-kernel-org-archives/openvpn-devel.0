Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5F0606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mxuB8TkZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WZ1BwFl7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CIEkux1h;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GZe1eqbY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g04SmleaxFEXh8KipYToHNJpiUMT6AuComRcoqk/8LU=; b=mxuB8TkZqwip/vXBKEqFcTY6UC
	PInaeB/730qfgYYNV62uoa8k2YuiSuRp7quhDN8HyeFW95LvCZGWHyfHIuO61qWSABPKlpZMOSyrN
	jRB7IRAPbFssJltV89QhBz/MzlHPpcGJZNc6GuzWU4rA1iTvHc7rW5U+GM4VQdakP334=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaDZj-000000003BI-1BCW;
	Sun, 06 Dec 2026 14:50:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaDZY-000000003B7-0ID3
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:50:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=T42ailFRhY6fpWjgSbmIN3hfoe8TglsNsFpfKdXehxs=; b=WZ1BwFl7+kJ3dfE1lbr5RsYP7n
 ZsrPcOfzun2bRZ98IM9H7UQ99bHB35vjiWeiei+IvzQm4N09iD6FGIRZFV2VZX2ExubX78LB9VIy7
 z1wypckj9LUVr/m+A14JHFSgcjOnH8wHFPWl2UwRtXjGzzMtX9OeZCLkA4kN5vkRKQLQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=T42ailFRhY6fpWjgSbmIN3hfoe8TglsNsFpfKdXehxs=; b=CIEkux1hueFq0jDIThJZD/A/w2
 0loCe27Frf17cKAlHHbZoyBaKIZKSL7Det4uoJhFLIZaYZLpO+aZ3Ywd5qV8Mb0WrqIVjFxQpBTrZ
 9w8zxAYj7BBsVvqVChL3A5OUHAjxTbmA2UC2Qs1kPZRPlxTQpF8obEamobtJuH5C8oko=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaDZW-000000005Qi-20TM for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:50:39 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so1408817f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 06:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796568632; x=1797173432; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=T42ailFRhY6fpWjgSbmIN3hfoe8TglsNsFpfKdXehxs=;
 b=GZe1eqbYvheBk3JBqJPAC6jykY5ZrcPRvwyNBF0pphFo4Cw2lgDS36oor2UyzRoxo3
 Q8WXKNJdjMURMaSaubWGXC4ppW8vE2O+lfiIA8TETgrDL7DwZ/ijSgLmFMwEvCQlJx/q
 95qIyxYRdb3WUChqNukyvH+0CgXZ+XTCxb/pTvu3RZVb0PA06m24qjesQ3G3/CmnbjhG
 XxTUeXWHbtV2HtWN85MjmVSZDYTqxqY8OeAPSi3KETuEMNwmvHxOta50zXIjJMeS1u+b
 azeaV82AZE8Ss5/DpW40FK8WFps5dwGQNTKQErFuMG/rO8Z1bIOrXS3CWJKGIrfOgjFq
 JHSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796568632; x=1797173432;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=T42ailFRhY6fpWjgSbmIN3hfoe8TglsNsFpfKdXehxs=;
 b=Uu0KeA1OsrHjGCSt8kVbwD/aLglfHqth3rpZScruP8dLf44L72tHSNvI/Sb4jUHS40
 a5LX7RzlPqGagSJC2dZeCLYcjRrBQLkkrea6qAAhX3QKA1pP890OESU7dbWvXZr8H3N7
 4QlPYibmAwOvpzr8+TiuLEHCxY+fioCD5fQ2ZCyX/o1Io5ro3WUEJVVgfkPlQ6iZikTY
 byn6CWeauj+c/KqVrTzz5qcGdUrGg6t3HwCdDWfZiuCjwKVDZW8B2q8rL36qSK0QGBSU
 Jjkw3bmOn4dwHs8iZ7SPf1Hx86Z/+JLyC5JEo+0Gz1Ls0POysBzQaO/Du5gFSq53gSNE
 qK/A==
X-Gm-Message-State: AB4q+uGw+Mf24DiUhAOF4+9OIoZxff4tuRbYgyijwpsPIsCov/XmKWuF
 wVYcT9NKiZ33rgU6wRDvKwxBrcLBQO/9WXlkmHGEFk/+dEmDdXzdhBEZtfTiRslYXLYJ/PCzmqw
 eb8BSv0FjY9gy1LLQbSl/TlPzZuckS/hcStONwwo2tVWsRddLW2T+LHtY9t75N2pJXQyZ7qlGUD
 /BO5p5Bg==
X-Gm-Gg: AZFdTZfAdgB7deESoXboSTrsNr/rBvVR44IO/i8F5qpmW0O2/lrxSDxVVgBP3iMHtJ+
 XLeAJxO1mh7OQDkv4hgVVKFP4hmUdDBjJxeVe+NL9YyChvxsgdge/PpDNgS/B8sr96tGBAZc6U4
 cgH90CFQx/PbjyHWs33qIvAMd72l1YmtZdR2+bSFSKdxbBjc4WxHTb9GqU2oyHy9xe+88rvOutD
 LYnVQmJkQQxc+wNidg0qlgIExPWc0xfxH+PtiHplk7mvmq1Smb1M320gv/iUc+/yZsO83jRzxGa
 YuX5rAA4NDe6bBAgYuXk9Yz+oNc4ICB6lve8oqOZg6htGkNu3vG+BlB4K9gmMz7jmhMscajscLL
 CZRMkGq1W0eQJLEOJlrvtIIp/VjKHLM+34J0juCg+O8qKCuRYBIyrAnTiQaLTq/+7/2vNRLWx8x
 JgizGHAH+NzhbnMtK/oFS2KSKRhRWuxBadbtBi0AdeIBzJab9AFD/vLV9PcJGyt+LLz0CzQnqQe
 +vL+i0AmIvjfGaqDcVwN0AY4G6T63+dEH6pi1yQ0lYQy11fvWsSsJAtVjt222KwdwjvBGZK7F0y
 EheLRe/uJIsenzpkbm530Avx4iIw22exDqRk/mLZXUhKz7X2VmrxNM22iPtHAd4X/WdIXVtIRIP
 LadQusJwoM749efZ8qI6VPvpLAO+cDLglsRcT8uu/xCjNyHN8AGSintYAx0dcxxio7EIDwVySHz
 goY99e9d50CRlXbg==
X-Received: by 2002:a05:6000:4716:b0:4ab:7c3:105 with SMTP id
 ffacd0b85a97d-4d1e974e017mr16418671f8f.22.1796568631770; 
 Sun, 06 Dec 2026 06:50:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174fe6fc7sm19555034f8f.57.2026.12.06.06.50.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 06:50:31 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 14:50:30 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d
X-Gerrit-Change-Number: 2371
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2371?usp=email>
X-Gerrit-Commit: ad89a773cfae46b2ccbfdf088ef4d5742eec3ad4
In-Reply-To: <gerrit.1795978080000.Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d@gerrit.openvpn.net>
References: <gerrit.1795978080000.Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc4MDgwMDAwLklhN2ExYjE2NDgxMGM5MzA0YzcyZDFmZTJhZTY2YjJmYTlhNWFkZTJkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3b362ea95102cec93102e0a6440f25ee5089d978-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaDZW-000000005Qi-20TM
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4738927853637868852=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4738927853637868852==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="GI8XHnjdtTo="; charset=UTF-8

--GI8XHnjdtTo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2371?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: options: share the p=
lain --dns server lookup
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

options: share the plain --dns server lookup

tuntap_options_=
postprocess_dns() and dhcp_options_postprocess_dns() had
identical loops to=
 find the first server without a non-plain transport,
DNSSEC or a non-stand=
ard port=2E Move them to first_plain_dns_server()=2E

Change-Id: Ia7a1b1648=
10c9304c72d1fe2ae66b2fa9a5ade2d
Signed-off-by: Razvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Acked-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit UR=
L: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371
Message-Id: <20261130221=
645=2E27178-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Eco=
m/openvpn-devel@lists=2Esourceforge=2Enet/msg42292=2Ehtml
Signed-off-by: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/options=2Ec
1 file c=
hanged, 56 insertions(+), 65 deletions(-)


  git pull ssh://gerrit=2Eopenv=
pn=2Enet:29418/openvpn refs/changes/71/2371/3

diff --git a/src/openvpn/opt=
ions=2Ec b/src/openvpn/options=2Ec
index 3491269=2E=2Ef3abd59 100644
--- a/=
src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -2727,6 +2727,35 @=
@
     }
 }
 
+/**
+ * Return the first server that needs no more than plai=
n DNS on port 53,
+ * or NULL if there is none=2E
+ */
+static const struct=
 dns_server *
+first_plain_dns_server(const struct dns_server *s)
+{
+    f=
or (; s; s =3D s->next)
+    {
+        bool non_standard_server_port =3D f=
alse;
+        for (size_t i =3D 0; i < s->addr_count; ++i)
+        {
+   =
         if (s->addr[i]=2Eport && s->addr[i]=2Eport !=3D 53)
+            {=

+                non_standard_server_port =3D true;
+                break=
;
+            }
+        }
+        if ((s->transport && s->transport !=3D=
 DNS_TRANSPORT_PLAIN)
+            || (s->dnssec && s->dnssec !=3D DNS_SECU=
RITY_NO) || non_standard_server_port)
+        {
+            /* Skip serve=
rs requiring unsupported config to be set */
+            continue;
+      =
  }
+        return s;
+    }
+    return NULL;
+}
+
 #if defined(_WIN32) |=
| defined(TARGET_ANDROID)
 /**
  * @brief Postprocess DNS related settings
=
@@ -2793,49 +2822,30 @@
     tt->dns_len =3D 0;
     tt->dns6_len =3D 0;
 
=
-    const struct dns_server *s =3D dns->servers;
-    while (s)
+    const=
 struct dns_server *s =3D first_plain_dns_server(dns->servers);
+    if (s)=

     {
-        bool non_standard_server_port =3D false;
+        bool ove=
rflow =3D false;
         for (size_t i =3D 0; i < s->addr_count; ++i)
    =
     {
-            if (s->addr[i]=2Eport && s->addr[i]=2Eport !=3D 53)
+  =
          if (s->addr[i]=2Efamily =3D=3D AF_INET && tt->dns_len + 1 < N_DHC=
P_ADDR)
             {
-                non_standard_server_port =3D true;
=
-                break;
+                tt->dns[tt->dns_len++] =3D ntohl(s=
->addr[i]=2Ein=2Ea4=2Es_addr);
+            }
+            else if (tt->dns=
6_len + 1 < N_DHCP_ADDR)
+            {
+                tt->dns6[tt->dns6_=
len++] =3D s->addr[i]=2Ein=2Ea6;
+            }
+            else
+        =
    {
+                overflow =3D true;
             }
         }
-      =
  if ((s->transport && s->transport !=3D DNS_TRANSPORT_PLAIN)
-            =
|| (s->dnssec && s->dnssec !=3D DNS_SECURITY_NO) || non_standard_server_por=
t)
+        if (overflow)
         {
-            /* Skip servers requiring=
 unsupported config to be set */
-            s =3D s->next;
+            m=
sg(M_WARN, "WARNING: couldn't copy all --dns server addresses to TUN/TAP");=

         }
-        else
-        {
-            bool overflow =3D false;
=
-            for (size_t i =3D 0; i < s->addr_count; ++i)
-            {
- =
               if (s->addr[i]=2Efamily =3D=3D AF_INET && tt->dns_len + 1 < =
N_DHCP_ADDR)
-                {
-                    tt->dns[tt->dns_len++]=
 =3D ntohl(s->addr[i]=2Ein=2Ea4=2Es_addr);
-                }
-            =
    else if (tt->dns6_len + 1 < N_DHCP_ADDR)
-                {
-          =
          tt->dns6[tt->dns6_len++] =3D s->addr[i]=2Ein=2Ea6;
-             =
   }
-                else
-                {
-                    overflow=
 =3D true;
-                }
-            }
-            if (overflow)
-  =
          {
-                msg(M_WARN, "WARNING: couldn't copy all --dns =
server addresses to TUN/TAP");
-            }
-            tt->dhcp_options=
 |=3D DHCP_OPTIONS_DHCP_OPTIONAL;
-            return;
-        }
+        =
tt->dhcp_options |=3D DHCP_OPTIONS_DHCP_OPTIONAL;
     }
 }
 
@@ -2948,43 +=
2958,24 @@
             d =3D d->next;
         }
 
-        const struct d=
ns_server *s =3D dns->servers;
-        while (s)
+        const struct dns=
_server *s =3D first_plain_dns_server(dns->servers);
+        if (s)
      =
   {
-            bool non_standard_server_port =3D false;
             for=
 (size_t i =3D 0; i < s->addr_count; ++i)
             {
-                i=
f (s->addr[i]=2Eport && s->addr[i]=2Eport !=3D 53)
+                const c=
har *option;
+                const char *value;
+                if (s->ad=
dr[i]=2Efamily =3D=3D AF_INET)
                 {
-                    non_=
standard_server_port =3D true;
-                    break;
+               =
     option =3D "DNS";
+                    value =3D print_in_addr_t(s->ad=
dr[i]=2Ein=2Ea4=2Es_addr, IA_NET_ORDER, &gc);
                 }
-         =
   }
-            if ((s->transport && s->transport !=3D DNS_TRANSPORT_PLAI=
N)
-                || (s->dnssec && s->dnssec !=3D DNS_SECURITY_NO) || non=
_standard_server_port)
-            {
-                /* Skip servers requ=
iring unsupported config to be set */
-                s =3D s->next;
-    =
        }
-            else
-            {
-                for (size_t i =
=3D 0; i < s->addr_count; ++i)
+                else
                 {
-  =
                  const char *option;
-                    const char *valu=
e;
-                    if (s->addr[i]=2Efamily =3D=3D AF_INET)
-          =
          {
-                        option =3D "DNS";
-                   =
     value =3D print_in_addr_t(s->addr[i]=2Ein=2Ea4=2Es_addr, IA_NET_ORDER,=
 &gc);
-                    }
-                    else
-                  =
  {
-                        option =3D "DNS6";
-                        va=
lue =3D print_in6_addr(s->addr[i]=2Ein=2Ea6, 0, &gc);
-                    =
}
-                    setenv_foreign_option(o, option, value, es);
+      =
              option =3D "DNS6";
+                    value =3D print_in6_a=
ddr(s->addr[i]=2Ein=2Ea6, 0, &gc);
                 }
-                brea=
k;
+                setenv_foreign_option(o, option, value, es);
          =
   }
         }
     }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2371?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Cha=
nge-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d
Gerrit-Change-Number: 237=
1
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revi=
ewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel =
<openvpn-devel@lists=2Esourceforge=2Enet>

--GI8XHnjdtTo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2371?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">options: share the plain --dns server lookup<br><br>tuntap_options_post=
process_dns() and dhcp_options_postprocess_dns() had<br>identical loops to =
find the first server without a non-plain transport,<br>DNSSEC or a non-sta=
ndard port=2E Move them to first_plain_dns_server()=2E<br><br>Change-Id: Ia=
7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d<br>Signed-off-by: Razvan Cojocaru &=
lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2371<br>Message-Id: &lt;20261130221645=2E27178-1-gert@greenie=2Emuc=2Ede&gt=
;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforg=
e=2Enet/msg42292=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt;<br>---<br>M src/openvpn/options=2Ec<br>1 file changed, 56 inser=
tions(+), 65 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/71/2371/3</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index 349=
1269=2E=2Ef3abd59 100644</span><br><span>--- a/src/openvpn/options=2Ec</spa=
n><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -2727,6 +2727,=
35 @@</span><br><span>     }</span><br><span> }</span><br><span> </span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * Return the first server that needs no more=
 than plain DNS on port 53,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * or NULL if there is none=2E</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+static const struct dns_server *</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+first_plain_dns_server(const struct dns_server *s)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    for (; s; s =3D s-&gt;next)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        bool non_standard_server_port =3D false;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        for (size_t=
 i =3D 0; i &lt; s-&gt;addr_count; ++i)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            if (s-&gt;addr[i]=2Eport &amp;&amp; s-&gt;addr[i]=2Ep=
ort !=3D 53)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
   non_standard_server_port =3D true;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                break;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        if ((s-&gt;transport &amp;&amp; s-&gt;transport !=3D DNS_TRANS=
PORT_PLAIN)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    || (s-&gt;dnssec &amp;&amp; s-&gt;dnssec !=3D DNS_SECURITY_NO) || non_s=
tandard_server_port)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   /* Skip servers requiring unsupported config to be set */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return s;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return NULL;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span> #if defined(_WIN32) || defined(TARGET_ANDROID)</span><br><=
span> /**</span><br><span>  * @brief Postprocess DNS related settings</span=
><br><span>@@ -2793,49 +2822,30 @@</span><br><span>     tt-&gt;dns_len =3D =
0;</span><br><span>     tt-&gt;dns6_len =3D 0;</span><br><span> </span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    const struct dns_server *s =
=3D dns-&gt;servers;</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   while (s)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st struct dns_server *s =3D first_plain_dns_server(dns-&gt;servers);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    if (s)</span><br><span=
>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        bool n=
on_standard_server_port =3D false;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        bool overflow =3D false;</span><br><span>         fo=
r (size_t i =3D 0; i &lt; s-&gt;addr_count; ++i)</span><br><span>         {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (s-&gt=
;addr[i]=2Eport &amp;&amp; s-&gt;addr[i]=2Eport !=3D 53)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            if (s-&gt;addr[i]=2Efamily=
 =3D=3D AF_INET &amp;&amp; tt-&gt;dns_len + 1 &lt; N_DHCP_ADDR)</span><br><=
span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
              non_standard_server_port =3D true;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                break;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                tt-&gt;dns[tt-&gt;dns_len++] =
=3D ntohl(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            else if (tt-&gt;dns6_len + 1 &lt; N_DHCP_ADD=
R)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                tt-&gt;=
dns6[tt-&gt;dns6_len++] =3D s-&gt;addr[i]=2Ein=2Ea6;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            else</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                overflow =3D true;</span><br><span>     =
        }</span><br><span>         }</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        if ((s-&gt;transport &amp;&amp; s-&gt;transport !=3D=
 DNS_TRANSPORT_PLAIN)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            || (s-&gt;dnssec &amp;&amp; s-&gt;dnssec !=3D DNS_SECURITY_NO) =
|| non_standard_server_port)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (overflow)</span><br><span>         {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-            /* Skip servers requiring u=
nsupported config to be set */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            s =3D s-&gt;next;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            msg(M_WARN, &quot;WARNING: couldn&#39;t copy=
 all --dns server addresses to TUN/TAP&quot;);</span><br><span>         }</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        else</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            bool overflow =3D false;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-            for (size_t i =
=3D 0; i &lt; s-&gt;addr_count; ++i)</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-            {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-                if (s-&gt;addr[i]=2Efamily =3D=3D AF_INET &amp;&amp;=
 tt-&gt;dns_len + 1 &lt; N_DHCP_ADDR)</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-                    tt-&gt;dns[tt-&gt;dns_len++] =3D ntohl(s-&g=
t;addr[i]=2Ein=2Ea4=2Es_addr);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-                }</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                else if (tt-&gt;dns6_len + 1 &lt; N_DHCP_ADDR)</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                    tt-&gt;dns6[t=
t-&gt;dns6_len++] =3D s-&gt;addr[i]=2Ein=2Ea6;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-                }</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-                else</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                    overflow =3D true;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                }</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            if (overflow)</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                msg(M_WARN, &quot;WARNING: couldn&#39;t co=
py all --dns server addresses to TUN/TAP&quot;);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-            tt-&gt;dhcp_options |=3D DHCP_OPTIONS_DHCP_O=
PTIONAL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            r=
eturn;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        tt-&gt;dhcp_optio=
ns |=3D DHCP_OPTIONS_DHCP_OPTIONAL;</span><br><span>     }</span><br><span>=
 }</span><br><span> </span><br><span>@@ -2948,43 +2958,24 @@</span><br><spa=
n>             d =3D d-&gt;next;</span><br><span>         }</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const struc=
t dns_server *s =3D dns-&gt;servers;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        while (s)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        const struct dns_server *s =3D first_plain_dns_server(=
dns-&gt;servers);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (s)</span><br><span>         {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-            bool non_standard_server_port =3D false;</spa=
n><br><span>             for (size_t i =3D 0; i &lt; s-&gt;addr_count; ++i)=
</span><br><span>             {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-                if (s-&gt;addr[i]=2Eport &amp;&amp; s-&gt;addr[i]=
=2Eport !=3D 53)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
             const char *option;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                const char *value;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                if (s-&gt;addr[i]=2Efamily =3D=
=3D AF_INET)</span><br><span>                 {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                    non_standard_server_port =3D =
true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
    break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
           option =3D &quot;DNS&quot;;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                    value =3D print_in_addr_t(s-&gt;addr=
[i]=2Ein=2Ea4=2Es_addr, IA_NET_ORDER, &amp;gc);</span><br><span>           =
      }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            }<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if ((s-&gt=
;transport &amp;&amp; s-&gt;transport !=3D DNS_TRANSPORT_PLAIN)</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                || (s-&gt;dnssec =
&amp;&amp; s-&gt;dnssec !=3D DNS_SECURITY_NO) || non_standard_server_port)<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-                /* Skip server=
s requiring unsupported config to be set */</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                s =3D s-&gt;next;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-            else</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                for (size_t i =3D 0; i &lt; s-&gt;addr_count; =
++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 else</span><br><span>                 {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                    const char *option;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                    const char *value;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                    i=
f (s-&gt;addr[i]=2Efamily =3D=3D AF_INET)</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                    {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                        option =3D &quot;DNS&quot;;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-                        v=
alue =3D print_in_addr_t(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr, IA_NET_ORDER, &a=
mp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
      }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
      else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
             option =3D &quot;DNS6&quot;;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                        value =3D print_in6_addr(s-&gt;=
addr[i]=2Ein=2Ea6, 0, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-                    }</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-                    setenv_foreign_option(o, option, value, es);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
option =3D &quot;DNS6&quot;;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                    value =3D print_in6_addr(s-&gt;addr[i]=2Ein=2E=
a6, 0, &amp;gc);</span><br><span>                 }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                break;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                setenv_foreign_option(o,=
 option, value, es);</span><br><span>             }</span><br><span>       =
  }</span><br><span>     }</span><br></pre><p>To view, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371?usp=3Demail">change 2371</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2371?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia=
7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2371 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojoc=
aru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--GI8XHnjdtTo=--


--===============4738927853637868852==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4738927853637868852==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4738927853637868852==--

