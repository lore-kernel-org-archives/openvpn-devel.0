Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD43D606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=N/PetG6v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AvdMVDGU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fD3mJX/4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fLqWifw5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v2B9aXhvzaxLDLIDenmF2J+gt0/EACS9K8P7Frm+gGs=; b=N/PetG6vG8UFm8sq6mXBWt3IYY
	yZGIsILH+PSxUnaZ+9RPwkslZYdFHj1TGsyK7bPKJKZksy40FgZzjRplJvqqglKUmwdDJCVkxcUrx
	x7HgBI1QSSIhGmB6HALLgBLR4acFrcu/zHZdn0B2G4Mo9dIdnCDo7grpDMBwMuY/fa8Y=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5tU-000000004Et-0zK9;
	Mon, 30 Nov 2026 18:14:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY5tS-000000004En-2vfK
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:14:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XKdXNVMzccQJKHYZyVh5HU3GVlyqxUJDbOQiN7IU87I=; b=AvdMVDGUY+GgQOSlEKYAH0dxlt
 zsspL5YjbZof5pGy6IsRLOPIq+umRLMhnaTqjUiycPpmZq4zD4N6nejfxOHZOy/R0Nb8CLbcuPE5u
 fnFEEU7dOzD1F/nihpHiv6Sb8QE7WrgQdKycaaTbFTAcWgpsSh5FFjpBZQsvf0PrBeMk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XKdXNVMzccQJKHYZyVh5HU3GVlyqxUJDbOQiN7IU87I=; b=fD3mJX/4z7ZqjilFu9zMttGNM1
 M36tYPk7IrygJfCn0IJuiVLSY7hcxNubkee7IXz/DJFdMmL7+Bv+elMx2XKZnkEuPMxXw8fTw11p9
 dhcoggfIl6x/M9MGDtAx02neQQt6SCkELB7yNE4VKab7/IjM03rw37lU7yJ/b0tNj5Bo=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY5tQ-000000006qL-39nE for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:14:26 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso133601545e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 10:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796062458; x=1796667258; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XKdXNVMzccQJKHYZyVh5HU3GVlyqxUJDbOQiN7IU87I=;
 b=fLqWifw5ub9MAgOnLkXUp7jRzZtg13NaxQP0LX1L1zSvXhc5iM3Yyc6eFA+l1CKRSX
 xcsJY6xC6QOxB/cxJzkT24X+gNW9YrfpmXpgDOf1gzHrXFpasmKZpoNPLNVrHpwyJrmz
 ZjlFQnYw+cxxA5W6Z7i81KZBSztdoBcxblYspV/lW2DqvdIDOJ9GiD0Pz283zvPe7IaN
 93s65HaB8EeW5Qn2qbDqyXn1GmDvH6CQOQVXcWGXs1ne0br+eXlMj9ZYNDfq3UBJYHM/
 x6LpkUzWu3ZvOgpBJHj+k4UFM/5vD9AypT5uRDGz+1diTMS7PQ9ofsh432XkAi7gkkzY
 dR8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796062458; x=1796667258;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XKdXNVMzccQJKHYZyVh5HU3GVlyqxUJDbOQiN7IU87I=;
 b=I5QN6BXd2uecRNCpMYEIQIDmkCj5BpaW1jMhhlPtk8ujRGvguqfPRu7y/UTveMWbg1
 RJqK17/juddXl9vpSOEiPcdyWgn2LdYkH1hAPFsypm1DX1+CPH3ziK157bPzackaw7Ht
 OiMLkIZkOzFJX4l75DEH7kZxK96pbB0fpVAQFSex9nV4UTWeM1F8fFn0Q1r9CsyW8l45
 f7vfa+iPAXp8FS1fQt7Ag5FSdzEq+snMRCABcmjV3+POlnFK51jDPJIlYS+vhIScKoyQ
 qcI5G8vurogJlYjkf+10gjjXyQP30RMbKjtOR62zwgQXNgrzJZWVuhOvGmToj9M9hmpX
 aysw==
X-Gm-Message-State: APuU4Z8IjLT45rZOsmFuc8K/mGDK2L/qw6UayIh0q6s9PH75u7CtMC4I
 JJosVjMyLTINsP7/CujCwvBml9plS9coKNmpfjODf+qPzHL+SzUfRy/AfksnJk5A6uVjJiFBrPu
 4o9ONnTalCUu+8+k5EZco2G10WXtbG9T9GSbJty7wz0FV+LLfEEH6PHGwRpAQ2TEQXllt
X-Gm-Gg: AZFdTZeSlHR3p4IuIZRYK5kzvzzU1IYaAIvuLBW/scSMkOAVVTn5yt4MBYO/3DhuVVt
 IfhL7NnI3tcYTREbjiwhbdRKmuyj58DgFdKG8OL17IK+oVZ2z285c/tDi4DdeWRSY3hckpnCawj
 i/e5boZrAmIhwULdCnCp8cDrCRtyAeGdB3lDGL9A8XOIv8SgR4p91amf+3zg9wYPd+LW6yny0Sd
 63aTnDaXvzhJ7QUttzTuKoRAKZkdlmCNrehDc6wU+N6penin5gmSnRAzb9LeSrDbkFWjrJ8ITRP
 RdidTu5yYx7YvZ+kZu1OwAiviQjyyMbSmSyfjy0l7f0PqayUpiAqLbd3oAi45Q4GJABj67ky6Zu
 WuM1KAxo7c7toVg84nOApgQ7D3dq9LtG0NINmKLPulqogvIQMtgiL61q9kZpeLqVkT1bPl3K3FF
 IxGSBKgsWzUF98VJG6Til+VOF/poOGibTQSjaP83RSahov+iedRaMeuoCtcrbfYxVGzarHJNtPA
 HuA0XiQbybjeWNcu2/e1wN6hKv5TdJFNbF0/8cz5Pt1AUrS21YeZlwem9TawUIVR533uL/38e9e
 zlf/VGvP9sxAqA7zLHvad3idriSEkLnty5fPAvC23hfkHlDPJaHqfIjADmmDCkbpqa++5jSFJ93
 YjoRYi/Ai3Y/g7CsNqQeAeRVT3F92ILV7bVwsT96p4iZM/7ISkKOo4RH6DKCOcPJ2pnAr9oS0FB
 icQfzxL5FkrEo2iMY=
X-Received: by 2002:a05:600c:4e16:b0:4bb:69b2:d3df with SMTP id
 5b1f17b1804b1-4bb88813024mr695746705e9.25.1796062457889; 
 Mon, 30 Nov 2026 10:14:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884911e3sm1168571885e9.6.2026.11.30.10.14.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:14:17 -0800 (PST)
X-Google-Original-From: "Marco Baffo (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 18:14:16 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408
X-Gerrit-Change-Number: 2360
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2360?usp=email>
X-Gerrit-Commit: d126bf6523147d534a5f6f4c31ff989476cd733b
In-Reply-To: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
References: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Nzc5MDExMDAwLkliMjBmNDk2NWYyNTQ3MmY0N2I5ODk4MWQ1NGVhZjRlMjI2OWQ3NDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d49b5ea83d99480e6a1da2750754490cdba57a28-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY5tQ-000000006qL-39nE
Subject: [Openvpn-devel] [M] Change in openvpn[master]: options: preserve
 local DNS across PUSH_UPDATE
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marco Baffo \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: marco@mandelbit.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: "Marco Baffo \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2847296673870725551=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2847296673870725551==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="yq6yYPB7peE="; charset=UTF-8

--yq6yYPB7peE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marco Baffo, R=C4=83zva=
n Cojocaru=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like you to =
reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2360?usp=3Demail

to look at the new patch set (#3)=2E

The followi=
ng approvals got outdated and were removed:
Code-Review+2 by R=C4=83zvan Co=
jocaru

The change is no longer submittable: Code-Review and checks~ChecksS=
ubmitRule are unsatisfied now=2E


Change subject: options: preserve local =
DNS across PUSH_UPDATE
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

options: preserve local DNS across PUSH_UPDATE

A DNS update cle=
ars the client's local DNS configuration along with
the previous pushed val=
ues=2E It also clears --dns-updown, so the DNS
script is skipped when the t=
unnel reopens=2E

Parse the first dns directive in a PUSH_UPDATE into a cop=
y of the
pre-connect DNS configuration and install the copy on success=2E
A=
ccumulate subsequent dns directives in the same update sequence and
use the=
 regular pull merge rules=2E For -dns, restore the local DNS
configuration=
=2E

Keep the active --dns-updown command and flags=2E Preserve from_dhcp
a=
cross dns updates so -dns can fall back to the current --dhcp-option
DNS va=
lues=2E Clear from_dhcp when DHCP options are replaced or removed=2E

GitHu=
b: OpenVPN/openvpn#1159

Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d74=
08
Signed-off-by: Marco Baffo <marco@mandelbit=2Ecom>
---
M doc/management-=
notes=2Etxt
M src/openvpn/options=2Ec
2 files changed, 58 insertions(+), 20=
 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/60/2360/3

diff --git a/doc/management-notes=2Etxt b/doc/management=
-notes=2Etxt
index a98b45f=2E=2Ea9f2b69 100644
--- a/doc/management-notes=
=2Etxt
+++ b/doc/management-notes=2Etxt
@@ -1210,9 +1210,13 @@
 The updatab=
le options are: "block-ipv6", "block-outside-dns", "dhcp-option",
 "dns", "=
ifconfig", "ifconfig-ipv6", "redirect-gateway", "redirect-private",
 "route=
", "route-gateway", "route-ipv6", "route-metric", "topology",
-"tun-mtu", "=
keepalive"=2E When a valid option is pushed, the receiving client will
-del=
ete every previous value and set new value, so the update of the option wil=
l
-not be incremental even when theoretically possible (ex=2E with "redirec=
t-gateway")=2E
+"tun-mtu", "keepalive"=2E When a valid option is pushed, th=
e receiving client
+replaces its previous values as a group=2E This also ap=
plies to options such as
+"redirect-gateway" that could otherwise be update=
d incrementally=2E
+For "dns", the client combines the new pushed values wi=
th its local "dns"
+configuration using the same rules as the initial pull=
=2E An update with "-dns"
+removes the pushed values and restores the local=
 "dns" configuration=2E
+
 The '-' symbol in front of an option means the o=
ption should be removed=2E
 When an option is used with '-', it cannot take=
 any parameter=2E
 The '?' symbol in front of an option means the option's =
update is optional
diff --git a/src/openvpn/options=2Ec b/src/openvpn/optio=
ns=2Ec
index 1e0b4d8=2E=2Eae6f4d7 100644
--- a/src/openvpn/options=2Ec
+++ =
b/src/openvpn/options=2Ec
@@ -2387,6 +2387,24 @@
     o->pre_connect->comp =
=3D o->comp;
 }
 
+static struct dns_options
+clone_pre_connect_dns_options=
(const struct options *options)
+{
+    const struct options_pre_connect *p=
p =3D options->pre_connect;
+    /* The server parses outgoing updates with=
 a temporary options struct=2E */
+    if (!pp)
+    {
+        return (str=
uct dns_options){ =2Egc =3D gc_new() };
+    }
+
+    /* Pull preprocessing=
 moves local servers to servers_prepull before saving=2E */
+    ASSERT(!op=
tions->pull || !pp->dns_options=2Eservers);
+    struct gc_arena gc =3D gc_=
new();
+    struct dns_options dns =3D clone_dns_options(&pp->dns_options, =
&gc);
+    dns=2Egc =3D gc;
+    return dns;
+}
+
 void
 pre_connect_restor=
e(struct options *o, struct gc_arena *gc)
 {
@@ -2427,9 +2445,7 @@
 
      =
   /* Free DNS options and reset them to pre-pull state */
         gc_free=
(&o->dns_options=2Egc);
-        struct gc_arena dns_gc =3D gc_new();
-    =
    o->dns_options =3D clone_dns_options(&pp->dns_options, &dns_gc);
-     =
   o->dns_options=2Egc =3D dns_gc;
+        o->dns_options =3D clone_pre_co=
nnect_dns_options(o);
 
         if (pp->client_nat_defined)
         {
@@ =
-3616,11 +3632,26 @@
     env_set_del(es, "route_redirect_gateway_ipv6");
 =
}
 
+/**
+ * @brief Install DNS options rebuilt from the pre-connect snapsh=
ot=2E
+ *
+ * For a `dns` update, apply the first pushed directive to the s=
napshot copy
+ * before calling=2E For `-dns`, pass the copy as-is=2E
+ *
+=
 * @param options Options to update=2E Its current `--dns-updown` and
+ *  =
              `--dhcp-option` values carry over=2E
+ * @param dns Replaceme=
nt DNS options=2E This function takes ownership of `dns=2Egc`=2E
+ */
 stat=
ic void
-reset_dns_options(struct options *options)
+replace_dns_options(st=
ruct options *options, struct dns_options dns)
 {
-    gc_free(&options->dn=
s_options=2Egc);
-    CLEAR(options->dns_options);
+    struct dns_options =
*current =3D &options->dns_options;
+
+    dns=2Eupdown =3D current->updown=
;
+    dns=2Eupdown_flags =3D current->updown_flags;
+    dns=2Efrom_dhcp =
=3D current->from_dhcp;
+    gc_free(&current->gc);
+    *current =3D dns;
=
 }
 
 static void
@@ -3646,7 +3677,6 @@
     CLEAR(o->domain_search_list);
=
     o->disable_nbt =3D 0;
     o->dhcp_options =3D 0;
-    CLEAR(options->=
dns_options=2Efrom_dhcp);
 
 #if defined(TARGET_ANDROID)
     o->http_proxy=
_port =3D 0;
@@ -3655,6 +3685,7 @@
 #else  /* if defined(_WIN32) || defined=
(TARGET_ANDROID) */
     delete_all_dhcp_fo(options, &es->list);
 #endif /*=
 if defined(_WIN32) || defined(TARGET_ANDROID) */
+    CLEAR(options->dns_o=
ptions=2Efrom_dhcp);
 }
 
 void
@@ -3712,7 +3743,7 @@
     else if (streq(p=
[0], "dns") && !p[1])
     {
         VERIFY_PERMISSION(OPT_P_DHCPDNS);
-  =
      reset_dns_options(options);
+        replace_dns_options(options, clo=
ne_pre_connect_dns_options(options));
     }
     else if (streq(p[0], "top=
ology") && !p[1])
     {
@@ -3806,12 +3837,11 @@
 }
 
 static bool
-check_d=
ns_option(struct options *options, char *p[], const msglvl_t msglevel, bool=
 pull_mode)
+add_dns_option(struct dns_options *dns, char *p[], const msglv=
l_t msglevel, bool pull_mode)
 {
     if (streq(p[1], "search-domains") && =
p[2])
     {
-        if (!dns_domain_list_append(&options->dns_options=2Es=
earch_domains, &p[2],
-                                    &options->dns_op=
tions=2Egc))
+        if (!dns_domain_list_append(&dns->search_domains, &p[=
2], &dns->gc))
         {
             msg(msglevel, "--dns %s contain inva=
lid characters", p[1]);
             return false;
@@ -3826,8 +3856,7 @@
  =
           return false;
         }
 
-        struct dns_server *server =
=3D
-            dns_server_get(&options->dns_options=2Eservers, priority, =
&options->dns_options=2Egc);
+        struct dns_server *server =3D dns_ser=
ver_get(&dns->servers, priority, &dns->gc);
 
         if (streq(p[3], "add=
ress"))
         {
@@ -3843,7 +3872,7 @@
         }
         else if (streq=
(p[3], "resolve-domains"))
         {
-            if (!dns_domain_list_app=
end(&server->domains, &p[4], &options->dns_options=2Egc))
+            if (=
!dns_domain_list_append(&server->domains, &p[4], &dns->gc))
             {
=
                 msg(msglevel, "--dns server %ld: %s contain invalid charac=
ters", priority, p[3]);
                 return false;
@@ -3963,12 +3992,17=
 @@
         if (!(options->push_update_options_found & OPT_P_U_DNS))
     =
    {
             VERIFY_PERMISSION(OPT_P_DHCPDNS);
-            if (!chec=
k_dns_option(options, p, msglevel, pull_mode))
+            /* Apply the fi=
rst DNS option to the saved local configuration=2E */
+            struct d=
ns_options dns =3D clone_pre_connect_dns_options(options);
+            if =
(!add_dns_option(&dns, p, msglevel, pull_mode))
             {
+           =
     gc_free(&dns=2Egc);
                 goto err;
             }
-       =
     reset_dns_options(options);
+            replace_dns_options(options, =
dns);
             options->push_update_options_found |=3D OPT_P_U_DNS;
+  =
          /* Skip add_option() to avoid adding this twice=2E */
+          =
  return;
         }
     }
     else if (streq(p[0], "dhcp-option") && p[1=
] && !p[3])
@@ -6409,7 +6443,7 @@
     else if (streq(p[0], "dns") && p[1])=

     {
         VERIFY_PERMISSION(OPT_P_DHCPDNS);
-        if (!check_dns_=
option(options, p, msglevel, pull_mode))
+        if (!add_dns_option(&opti=
ons->dns_options, p, msglevel, pull_mode))
         {
             goto err=
;
         }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2360?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: new=
patchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib=
20f4965f25472f47b98981d54eaf4e2269d7408
Gerrit-Change-Number: 2360
Gerrit-P=
atchSet: 3
Gerrit-Owner: Marco Baffo <marco@mandelbit=2Ecom>
Gerrit-Reviewe=
r: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan C=
ojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: Heiko Hund <heiko@ist=2Eeigentli=
ch=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>
Gerrit-Attention: Marco Baffo <marco@mandelbit=2Ecom>
Gerrit-Attention: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>

--yq6yYPB7peE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marco Baffo, R=C4=83zvan Cojocaru=2E </=
p>
<p>Marco Baffo <strong>uploaded patch set #3</strong> to this change=2E<=
/p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demai=
l">View Change</a></p><p>The following approvals got outdated and were remo=
ved:
Code-Review+2 by R=C4=83zvan Cojocaru</p><p>The change is no longer su=
bmittable: Code-Review and checks~ChecksSubmitRule are unsatisfied now=2E</=
p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">options: preserve local DNS across PUSH_UPDATE<br><br>A DNS=
 update clears the client&#39;s local DNS configuration along with<br>the p=
revious pushed values=2E It also clears --dns-updown, so the DNS<br>script =
is skipped when the tunnel reopens=2E<br><br>Parse the first dns directive =
in a PUSH_UPDATE into a copy of the<br>pre-connect DNS configuration and in=
stall the copy on success=2E<br>Accumulate subsequent dns directives in the=
 same update sequence and<br>use the regular pull merge rules=2E For -dns, =
restore the local DNS<br>configuration=2E<br><br>Keep the active --dns-updo=
wn command and flags=2E Preserve from_dhcp<br>across dns updates so -dns ca=
n fall back to the current --dhcp-option<br>DNS values=2E Clear from_dhcp w=
hen DHCP options are replaced or removed=2E<br><br>GitHub: OpenVPN/openvpn#=
1159<br><br>Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408<br>Signed-=
off-by: Marco Baffo &lt;marco@mandelbit=2Ecom&gt;<br>---<br>M doc/managemen=
t-notes=2Etxt<br>M src/openvpn/options=2Ec<br>2 files changed, 58 insertion=
s(+), 20 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eop=
envpn=2Enet:29418/openvpn refs/changes/60/2360/3</pre><pre style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/doc/m=
anagement-notes=2Etxt b/doc/management-notes=2Etxt</span><br><span>index a9=
8b45f=2E=2Ea9f2b69 100644</span><br><span>--- a/doc/management-notes=2Etxt<=
/span><br><span>+++ b/doc/management-notes=2Etxt</span><br><span>@@ -1210,9=
 +1210,13 @@</span><br><span> The updatable options are: &quot;block-ipv6&q=
uot;, &quot;block-outside-dns&quot;, &quot;dhcp-option&quot;,</span><br><sp=
an> &quot;dns&quot;, &quot;ifconfig&quot;, &quot;ifconfig-ipv6&quot;, &quot=
;redirect-gateway&quot;, &quot;redirect-private&quot;,</span><br><span> &qu=
ot;route&quot;, &quot;route-gateway&quot;, &quot;route-ipv6&quot;, &quot;ro=
ute-metric&quot;, &quot;topology&quot;,</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-&quot;tun-mtu&quot;, &quot;keepalive&quot;=2E When a vali=
d option is pushed, the receiving client will</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-delete every previous value and set new value, so t=
he update of the option will</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-not be incremental even when theoretically possible (ex=2E with &quo=
t;redirect-gateway&quot;)=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+&quot;tun-mtu&quot;, &quot;keepalive&quot;=2E When a valid option =
is pushed, the receiving client</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+replaces its previous values as a group=2E This also applies to=
 options such as</span><br><span style=3D"color: hsl(120, 100%, 40%);">+&qu=
ot;redirect-gateway&quot; that could otherwise be updated incrementally=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+For &quot;dns&quot;,=
 the client combines the new pushed values with its local &quot;dns&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+configuration using t=
he same rules as the initial pull=2E An update with &quot;-dns&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+removes the pushed values =
and restores the local &quot;dns&quot; configuration=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span> The &#39;-&#39; symbo=
l in front of an option means the option should be removed=2E</span><br><sp=
an> When an option is used with &#39;-&#39;, it cannot take any parameter=
=2E</span><br><span> The &#39;?&#39; symbol in front of an option means the=
 option&#39;s update is optional</span><br><span>diff --git a/src/openvpn/o=
ptions=2Ec b/src/openvpn/options=2Ec</span><br><span>index 1e0b4d8=2E=2Eae6=
f4d7 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+=
++ b/src/openvpn/options=2Ec</span><br><span>@@ -2387,6 +2387,24 @@</span><=
br><span>     o-&gt;pre_connect-&gt;comp =3D o-&gt;comp;</span><br><span> }=
</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic struct dns_options</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+clone_pre_connect_dns_options(const struct options *options)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    const struct options_pre_connect *pp =3D op=
tions-&gt;pre_connect;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    /* The server parses outgoing updates with a temporary options struc=
t=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!pp)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        return (struct dns_option=
s){ =2Egc =3D gc_new() };</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Pull preprocessing m=
oves local servers to servers_prepull before saving=2E */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    ASSERT(!options-&gt;pull || !pp-&=
gt;dns_options=2Eservers);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct dns_options dns =3D clone_dns_options(&a=
mp;pp-&gt;dns_options, &amp;gc);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    dns=2Egc =3D gc;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    return dns;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span> void</span><br><span> pre_connect_restore(struct options *o, stru=
ct gc_arena *gc)</span><br><span> {</span><br><span>@@ -2427,9 +2445,7 @@</=
span><br><span> </span><br><span>         /* Free DNS options and reset the=
m to pre-pull state */</span><br><span>         gc_free(&amp;o-&gt;dns_opti=
ons=2Egc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        str=
uct gc_arena dns_gc =3D gc_new();</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        o-&gt;dns_options =3D clone_dns_options(&amp;pp-&gt;dns=
_options, &amp;dns_gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        o-&gt;dns_options=2Egc =3D dns_gc;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        o-&gt;dns_options =3D clone_pre_connect_dn=
s_options(o);</span><br><span> </span><br><span>         if (pp-&gt;client_=
nat_defined)</span><br><span>         {</span><br><span>@@ -3616,11 +3632,2=
6 @@</span><br><span>     env_set_del(es, &quot;route_redirect_gateway_ipv6=
&quot;);</span><br><span> }</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * @brief Install DNS options rebuilt from the pre-connect snapsh=
ot=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * For a `dns` update, apply th=
e first pushed directive to the snapshot copy</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * before calling=2E For `-dns`, pass the copy as=
-is=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * @param options Options to u=
pdate=2E Its current `--dns-updown` and</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *                `--dhcp-option` values carry over=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param dns Replac=
ement DNS options=2E This function takes ownership of `dns=2Egc`=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span> static=
 void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-reset_dns_option=
s(struct options *options)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+replace_dns_options(struct options *options, struct dns_options dns)=
</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  gc_free(&amp;options-&gt;dns_options=2Egc);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    CLEAR(options-&gt;dns_options);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    struct dns_options *current =3D=
 &amp;options-&gt;dns_options;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    dns=
=2Eupdown =3D current-&gt;updown;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    dns=2Eupdown_flags =3D current-&gt;updown_flags;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    dns=2Efrom_dhcp =3D curr=
ent-&gt;from_dhcp;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   gc_free(&amp;current-&gt;gc);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    *current =3D dns;</span><br><span> }</span><br><span> </sp=
an><br><span> static void</span><br><span>@@ -3646,7 +3677,6 @@</span><br><=
span>     CLEAR(o-&gt;domain_search_list);</span><br><span>     o-&gt;disab=
le_nbt =3D 0;</span><br><span>     o-&gt;dhcp_options =3D 0;</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    CLEAR(options-&gt;dns_options=2E=
from_dhcp);</span><br><span> </span><br><span> #if defined(TARGET_ANDROID)<=
/span><br><span>     o-&gt;http_proxy_port =3D 0;</span><br><span>@@ -3655,=
6 +3685,7 @@</span><br><span> #else  /* if defined(_WIN32) || defined(TARGE=
T_ANDROID) */</span><br><span>     delete_all_dhcp_fo(options, &amp;es-&gt;=
list);</span><br><span> #endif /* if defined(_WIN32) || defined(TARGET_ANDR=
OID) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(op=
tions-&gt;dns_options=2Efrom_dhcp);</span><br><span> }</span><br><span> </s=
pan><br><span> void</span><br><span>@@ -3712,7 +3743,7 @@</span><br><span> =
    else if (streq(p[0], &quot;dns&quot;) &amp;&amp; !p[1])</span><br><span=
>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_DHCPDNS);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        reset_dns_options(opti=
ons);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        replac=
e_dns_options(options, clone_pre_connect_dns_options(options));</span><br><=
span>     }</span><br><span>     else if (streq(p[0], &quot;topology&quot;)=
 &amp;&amp; !p[1])</span><br><span>     {</span><br><span>@@ -3806,12 +3837=
,11 @@</span><br><span> }</span><br><span> </span><br><span> static bool</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-check_dns_option(struct =
options *options, char *p[], const msglvl_t msglevel, bool pull_mode)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+add_dns_option(struct dns=
_options *dns, char *p[], const msglvl_t msglevel, bool pull_mode)</span><b=
r><span> {</span><br><span>     if (streq(p[1], &quot;search-domains&quot;)=
 &amp;&amp; p[2])</span><br><span>     {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        if (!dns_domain_list_append(&amp;options-&gt;dns=
_options=2Esearch_domains, &amp;p[2],</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                                    &amp;options-&gt;dns_op=
tions=2Egc))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 if (!dns_domain_list_append(&amp;dns-&gt;search_domains, &amp;p[2], &amp;d=
ns-&gt;gc))</span><br><span>         {</span><br><span>             msg(msg=
level, &quot;--dns %s contain invalid characters&quot;, p[1]);</span><br><s=
pan>             return false;</span><br><span>@@ -3826,8 +3856,7 @@</span>=
<br><span>             return false;</span><br><span>         }</span><br><=
span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-        struct =
dns_server *server =3D</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            dns_server_get(&amp;options-&gt;dns_options=2Eservers, priorit=
y, &amp;options-&gt;dns_options=2Egc);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        struct dns_server *server =3D dns_server_get(&am=
p;dns-&gt;servers, priority, &amp;dns-&gt;gc);</span><br><span> </span><br>=
<span>         if (streq(p[3], &quot;address&quot;))</span><br><span>      =
   {</span><br><span>@@ -3843,7 +3872,7 @@</span><br><span>         }</span=
><br><span>         else if (streq(p[3], &quot;resolve-domains&quot;))</spa=
n><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            if (!dns_domain_list_append(&amp;server-&gt;domains, &amp;p[4]=
, &amp;options-&gt;dns_options=2Egc))</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            if (!dns_domain_list_append(&amp;server-&gt;d=
omains, &amp;p[4], &amp;dns-&gt;gc))</span><br><span>             {</span><=
br><span>                 msg(msglevel, &quot;--dns server %ld: %s contain =
invalid characters&quot;, priority, p[3]);</span><br><span>                =
 return false;</span><br><span>@@ -3963,12 +3992,17 @@</span><br><span>    =
     if (!(options-&gt;push_update_options_found &amp; OPT_P_U_DNS))</span>=
<br><span>         {</span><br><span>             VERIFY_PERMISSION(OPT_P_D=
HCPDNS);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            i=
f (!check_dns_option(options, p, msglevel, pull_mode))</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            /* Apply the first DNS optio=
n to the saved local configuration=2E */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            struct dns_options dns =3D clone_pre_conne=
ct_dns_options(options);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            if (!add_dns_option(&amp;dns, p, msglevel, pull_mode))</sp=
an><br><span>             {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                gc_free(&amp;dns=2Egc);</span><br><span>           =
      goto err;</span><br><span>             }</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            reset_dns_options(options);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            replace_dns_option=
s(options, dns);</span><br><span>             options-&gt;push_update_optio=
ns_found |=3D OPT_P_U_DNS;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            /* Skip add_option() to avoid adding this twice=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            return;</s=
pan><br><span>         }</span><br><span>     }</span><br><span>     else i=
f (streq(p[0], &quot;dhcp-option&quot;) &amp;&amp; p[1] &amp;&amp; !p[3])</=
span><br><span>@@ -6409,7 +6443,7 @@</span><br><span>     else if (streq(p[=
0], &quot;dns&quot;) &amp;&amp; p[1])</span><br><span>     {</span><br><spa=
n>         VERIFY_PERMISSION(OPT_P_DHCPDNS);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        if (!check_dns_option(options, p, msglevel, =
pull_mode))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
if (!add_dns_option(&amp;options-&gt;dns_options, p, msglevel, pull_mode))<=
/span><br><span>         {</span><br><span>             goto err;</span><br=
><span>         }</span><br></pre><p>To view, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail">change 2360</a>=2E To unsu=
bscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ib20f4965f254=
72f47b98981d54eaf4e2269d7408 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2360 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: Marco Baffo &lt;marco@mandel=
bit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: Heiko Hund &lt;heiko@ist=2Eeigentl=
ich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel =
&lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Marco Baffo &lt;marco@mandelbit=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--yq6yYPB7peE=--


--===============2847296673870725551==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2847296673870725551==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2847296673870725551==--

