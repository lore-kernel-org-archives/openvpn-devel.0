Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A9160A262D
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NeHaQLI6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LTsnJdWk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aWkp3KzF;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PzO9+KqN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lOTDfr4OtI8bVF4+lhbfNf0ugxRZgi5/VbsukzprTvg=; b=NeHaQLI62CgEVyFlzav0Rm6slz
	PjUOK07i5f+/F0I3Tyq63+ggzmu/sZirKjNzTFq3G2f0m6fZSWZTHF3SutAtAQmqXfR1PlSLPxe/f
	Y0C7qCLXNBijw/+8pT9EWGhBQuBd2DHQCGUTfm1Gm5NbRIZl+IOvZarU8W04UofhmMSM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbiQQ-000000007nb-0ZjB;
	Thu, 10 Dec 2026 17:59:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbiQO-000000007nU-0gZI
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 17:59:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U4rge4mDG5SgwFlU0umBzVvnX+A9L2cx1AY3HgNejTI=; b=LTsnJdWky6LHkd/uQwo4sD74oo
 2EP7MLJlB034bwRqGLOyeEonrHoP7aZskuzQLdDMf0rPKGsapMjP6RE++FLKkjV92j01sS7MxD5uv
 KtEnx6U9cda3qzTZE1C7wx38C0QNwqjLJp8+RhK1n5XODfTFyeqXoifznH2phZd/qFvc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U4rge4mDG5SgwFlU0umBzVvnX+A9L2cx1AY3HgNejTI=; b=aWkp3KzFovuHuIys7ThYNZcENA
 KYY1x/kbwftuNGYrL70kdaF7Zk7ZBGpe779dZCrZUR7trKgGL6xWL8pF885ddEM2E+NqgxPSIwnSC
 2gbiBlqWdepDGPBeS98TaWnBRxrEhl0QOmkSNp0Kw8pPuStZVbjvN3sABsFhGjLe1Dms=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbiQM-000000000hu-3w78 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 17:59:24 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc27d2eb4cso198025e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 09:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796925556; x=1797530356; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=U4rge4mDG5SgwFlU0umBzVvnX+A9L2cx1AY3HgNejTI=;
 b=PzO9+KqNWTptkZNtHJSE0jf9/wsYlmosYGhKk1zFibKxfKuntBt/OfTNmRVqsP1eMP
 xUvE1z8mTzzJvXvNXnaiLfVZOumH+1eKBS1OfwkZVBNSrCx7TQfLEYwK5By+VqDfD65G
 Tz07AXw0F5gGSa5maNObulb8OCBrlBjD/qf1MhvI2mWvAyhiFg2Q/g/m7S3aQfjKqE4q
 tdYsKfQjDdmWL8XFSJiuEu5y2F5HufwnKLULlvXTcOqWAYGDm9si1cL6MRyA87WzOYux
 V0ZkPwafJln45awDHbb9l9FOT3os5jAE96BJmDGQ+AY2X3z9T0yJRJVE9IO8OkEO+RMA
 Kr+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796925556; x=1797530356;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=U4rge4mDG5SgwFlU0umBzVvnX+A9L2cx1AY3HgNejTI=;
 b=kProRPDAs6UYnbJGQoys0LkGVCTNi0SeKRczyGCftyt4eORFgIstN96q3DO0kSftka
 lgFCtTzALQtIAlPBcQguMo5iTLe/UmRiytdIIvCcqjtVqu79dpohDiRwlhr2apnhDKS7
 kgs1tWxibYagRh73ewWFCit4En/YdWJ6ITMz8kAr6YRc/8+6QsLShHQwUlhx6054yur6
 V38GYFtZvgfptkdHqJumIjACjS1jxdo+MWUCQVUJv76hTfZtX2fwjuaa2CADRirP7Eoz
 Orjlm/51IPGBwEva0UBs/qlSbShml/DlFPAwMJkXhdCNNi2+MwqVuDjhhj1fHaLGaOb6
 GQ+Q==
X-Gm-Message-State: APuU4Z8cUi/Lvi7hl63MY0lEAQCQpNw5G40HCKM2RDgAYrOOzlEVncUZ
 P++26HLhpGkBX5heo58nFS7kz67KtBGwE5icHKCEiwPJ6Roo6viIQ8+QosbOhtQnW9YUYVrXrFA
 bCPtFKVqWEVyVD37DklDHtLpnw/dbxcxTe6iwV/NgaOG0VQsfGTQHX2dBk6FOS3xnBjcn
X-Gm-Gg: AZFdTZcP8+LR4+RlZq0lNSPI/1gVBAW+fcGbV6PiALgQ+j5yw/NswKhMmax7GmhBI0v
 MT+4G600oi9ziiALhYDmCAL9ukYHUeCLDrkNT5dTFZ5vtGvvPgmuagYNb+gOFgHJcNxWXME4noE
 eiSskS0PemTOeBMVRYYS5kOJ1rzDTenD8CORwdbv3Q3Lw2aqc+n1Qj+zpXmiM8HOnVp+31ZY6ui
 V7/UdtGnPdqOkqZVw4YIvvXvlL64odbvyjcNH5cRxMHYqHtN9YtZLJgjFWtiLL+UO3OdcYafnll
 WBZCqtoc/8K3CmQqhLfDlG0giSi9UujQrNE/IKHeYjYxCA3WWqDNlcihEZ3X4VHcX6l4TzFzma8
 azfvi9cQrA5TPfD2uUhPetrewyPEbKjXcZ6wWHFCu3EqnAgAkPu2UYR2oOVlYs1hE+RNi1YIzpn
 vE+64p+ijPE/4tpPGzA4ewibmST37a80nTwdXFv4jkQVrs00Q60+xB/hcQjG0vHsSwcI3xoQ0wR
 bIvZjkD8fU3GoGEt41ifpklOsDWxqyEvB9vKN3fxdkLl3hcGMj/bgvT/5iisGP8dX93jK6BlYEe
 WzzWCGsgY2z+olxBTix5uNAnCR2SjGKwhPiQJ1Vz/HROdcRvOsIibl6Q8BNXX+WuhZ80fS1bmMH
 quEJwY0+89RPBjfisoOUyro4FCeKGi6uI9RaQvTl4nJ7WeGtL4HLwlF81wGNox+rGU+cKMdZgun
 Bj6hso/qbAQb3wwf8=
X-Received: by 2002:a05:600c:3e0d:b0:4ba:761:c0c5 with SMTP id
 5b1f17b1804b1-4bc279f2491mr2682435e9.5.1796925556143; 
 Thu, 10 Dec 2026 09:59:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27d4d4d8sm1148415e9.6.2026.12.10.09.59.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:59:15 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 17:59:13 +0000
To: chugly <charlie.vigue@openvpn.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I21d782780b7f89b3061dd97500589a24415afc23
X-Gerrit-Change-Number: 1704
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1704?usp=email>
X-Gerrit-Commit: 2aac1148066520e3b2598d7e6f4bebd686abdb09
In-Reply-To: <gerrit.1779882108000.I21d782780b7f89b3061dd97500589a24415afc23@gerrit.openvpn.net>
References: <gerrit.1779882108000.I21d782780b7f89b3061dd97500589a24415afc23@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzc5ODgyMTA4MDAwLkkyMWQ3ODI3ODBiN2Y4OWIzMDYxZGQ5NzUwMDU4OWEyNDQxNWFmYzIzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c349f3fe47f799832826019f7b2b76961cb4d60b-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbiQM-000000000hu-3w78
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: Don't delete
 pre-existing host route to VPN server on disconnect
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, charlie.vigue@openvpn.com
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3290109980612207550=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3290109980612207550==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/BzAMrb8620="; charset=UTF-8

--/BzAMrb8620=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, R=C4=83zv=
an Cojocaru, chugly=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, chugly, 
=

I'd like you to reexamine a change=2E Please visit

    https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1704?usp=3Demail

to look at the new patch set (#2=
)=2E

The following approvals got outdated and were removed:
Code-Review+1 =
by chugly, Code-Review-1 by R=C4=83zvan Cojocaru


Change subject: route: D=
on't delete pre-existing host route to VPN server on disconnect
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

route: Don't delete pr=
e-existing host route to VPN server on disconnect

When a host route to the=
 VPN server already exists at connect time
(e=2Eg=2E a manually configured =
static route), add_route3() returns true
for both "successfully added" and =
"already exists" but discards the
per-route RT_ADDED bit, since it operates=
 on a local struct route_ipv4=2E
The caller in redirect_default_route_to_vp=
n() then sets RL_DID_LOCAL
unconditionally, and on disconnect undo_redirect=
_default_route_to_vpn()
asks del_route3() to delete it -- which forces RT_A=
DDED on a fresh struct,
bypassing delete_route()'s protective guard=2E The =
result: the pre-existing
route gets removed=2E

Change add_route3() to retu=
rn RTA_SUCCESS / RTA_EEXIST / RTA_ERROR by
inspecting the local struct's RT=
_ADDED bit after add_route()=2E Only set
RL_DID_LOCAL on RTA_SUCCESS so a p=
re-existing route survives disconnect=2E
Apply the same fix to the DHCP/DNS=
 bypass routes via a new
route_bypass=2Ebypass_added bitmask so each entry =
is only deleted on undo
if we added it=2E

GitHub: #970

Change-Id: I21d782=
780b7f89b3061dd97500589a24415afc23
Signed-off-by: Lev Stipakov <lev@openvpn=
=2Enet>
---
M src/openvpn/route=2Ec
M src/openvpn/route=2Eh
2 files changed=
, 41 insertions(+), 19 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/04/1704/2

diff --git a/src/openvpn/route=2Ec=
 b/src/openvpn/route=2Ec
index 5f192fb=2E=2E28a2b66 100644
--- a/src/openvp=
n/route=2Ec
+++ b/src/openvpn/route=2Ec
@@ -882,7 +882,10 @@
     return re=
t;
 }
 
-static bool
+/* Returns RTA_SUCCESS, RTA_EEXIST or RTA_ERROR=2E RT=
A_EEXIST means the
+ * route was already present in the system and was not =
added by us; the
+ * caller must not delete it on undo=2E */
+static int
 a=
dd_route3(in_addr_t network, in_addr_t netmask, in_addr_t gateway, const st=
ruct tuntap *tt,
            unsigned int flags, const struct route_gateway=
_info *rgi, const struct env_set *es,
            openvpn_net_ctx_t *ctx)
@=
@ -894,7 +897,11 @@
     r=2Enetwork =3D network;
     r=2Enetmask =3D netm=
ask;
     r=2Egateway =3D gateway;
-    return add_route(&r, tt, flags, rgi=
, es, ctx);
+    if (!add_route(&r, tt, flags, rgi, es, ctx))
+    {
+     =
   return RTA_ERROR;
+    }
+    return (r=2Eflags & RT_ADDED) ? RTA_SUCCES=
S : RTA_EEXIST;
 }
 
 static void
@@ -913,39 +920,44 @@
 }
 
 static bool
-=
add_bypass_routes(const struct route_bypass *rb, in_addr_t gateway,
+add_by=
pass_routes(struct route_bypass *rb, in_addr_t gateway,
                   =
const struct tuntap *tt, unsigned int flags,
                   const struc=
t route_gateway_info *rgi,
                   const struct env_set *es, ope=
nvpn_net_ctx_t *ctx)
 {
-    int ret =3D true;
+    bool ret =3D true;
+   =
 rb->bypass_added =3D 0;
     for (int i =3D 0; i < rb->n_bypass; ++i)
    =
 {
         if (rb->bypass[i])
         {
-            ret =3D add_route3(r=
b->bypass[i], IPV4_NETMASK_HOST, gateway, tt, flags | ROUTE_REF_GW,
-      =
                       rgi, es, ctx)
-                  && ret;
+          =
  int status =3D add_route3(rb->bypass[i], IPV4_NETMASK_HOST, gateway, tt,
=
+                                    flags | ROUTE_REF_GW, rgi, es, ctx);
+=
            if (status =3D=3D RTA_SUCCESS)
+            {
+                =
rb->bypass_added |=3D (1u << i);
+            }
+            ret =3D (statu=
s !=3D RTA_ERROR) && ret;
         }
     }
     return ret;
 }
 
 static v=
oid
-del_bypass_routes(const struct route_bypass *rb, in_addr_t gateway,
+d=
el_bypass_routes(struct route_bypass *rb, in_addr_t gateway,
              =
     const struct tuntap *tt, unsigned int flags,
                   const =
struct route_gateway_info *rgi,
                   const struct env_set *es=
, openvpn_net_ctx_t *ctx)
 {
-    int i;
-    for (i =3D 0; i < rb->n_bypas=
s; ++i)
+    for (int i =3D 0; i < rb->n_bypass; ++i)
     {
-        if (r=
b->bypass[i])
+        if (rb->bypass[i] && (rb->bypass_added & (1u << i)))=

         {
             del_route3(rb->bypass[i], IPV4_NETMASK_HOST, gatew=
ay, tt, flags | ROUTE_REF_GW, rgi, es,
                        ctx);
      =
   }
     }
+    rb->bypass_added =3D 0;
 }
 
 static bool
@@ -1000,12 +101=
2,16 @@
                 if ((rl->spec=2Eflags & RTSA_REMOTE_HOST)
        =
             && rl->spec=2Eremote_host !=3D IPV4_INVALID_ADDR)
            =
     {
-                    ret =3D add_route3(rl->spec=2Eremote_host, IPV4=
_NETMASK_HOST, rl->rgi=2Egateway=2Eaddr,
-                                 =
    tt, flags | ROUTE_REF_GW, &rl->rgi, es, ctx);
-                    if (=
ret)
+                    int status =3D add_route3(rl->spec=2Eremote_host,=
 IPV4_NETMASK_HOST,
+                                            rl->rgi=2E=
gateway=2Eaddr, tt, flags | ROUTE_REF_GW,
+                                =
            &rl->rgi, es, ctx);
+                    /* only flag as ours-t=
o-undo when we actually added it;
+                     * a pre-existing ro=
ute (RTA_EEXIST) must survive disconnect */
+                    if (status=
 =3D=3D RTA_SUCCESS)
                     {
                         rl->if=
lags |=3D RL_DID_LOCAL;
                     }
+                    ret =3D=
 (status !=3D RTA_ERROR);
                 }
                 else
        =
         {
@@ -1024,13 +1040,15 @@
                 if (rl->flags & RG_DEF1=
)
                 {
                     /* add new default route (1st com=
ponent) */
-                    ret =3D add_route3(0x00000000, 0x80000000, =
rl->spec=2Eremote_endpoint, tt, flags,
-                                   =
  &rl->rgi, es, ctx)
+                    ret =3D (add_route3(0x00000000, 0=
x80000000, rl->spec=2Eremote_endpoint, tt, flags,
+                        =
              &rl->rgi, es, ctx)
+                           !=3D RTA_ERROR=
)
                           && ret;
 
                     /* add new defa=
ult route (2nd component) */
-                    ret =3D add_route3(0x8000=
0000, 0x80000000, rl->spec=2Eremote_endpoint, tt, flags,
-                 =
                    &rl->rgi, es, ctx)
+                    ret =3D (add_ro=
ute3(0x80000000, 0x80000000, rl->spec=2Eremote_endpoint, tt, flags,
+      =
                                &rl->rgi, es, ctx)
+                       =
    !=3D RTA_ERROR)
                           && ret;
                 }
 =
                else
@@ -1044,7 +1062,8 @@
                     }
 
       =
              /* add new default route */
-                    ret =3D add_=
route3(0, 0, rl->spec=2Eremote_endpoint, tt, flags, &rl->rgi, es, ctx)
+   =
                 ret =3D (add_route3(0, 0, rl->spec=2Eremote_endpoint, tt, =
flags, &rl->rgi, es, ctx)
+                           !=3D RTA_ERROR)
     =
                      && ret;
                 }
             }
diff --git =
a/src/openvpn/route=2Eh b/src/openvpn/route=2Eh
index 0d33d36=2E=2E3c137d0 =
100644
--- a/src/openvpn/route=2Eh
+++ b/src/openvpn/route=2Eh
@@ -54,6 +54=
,9 @@
 #define N_ROUTE_BYPASS 8
     int n_bypass;
     in_addr_t bypass[N_=
ROUTE_BYPASS];
+    /* bit i set when bypass[i] was actually added by us (s=
o we may delete
+     * it on undo); cleared when the route already existed=
 in the system=2E */
+    unsigned int bypass_added;
 };
 
 struct route_sp=
ecial_addr

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
704?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpa=
tchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I21d=
782780b7f89b3061dd97500589a24415afc23
Gerrit-Change-Number: 1704
Gerrit-Pat=
chSet: 2
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: chugly <charlie=2Evigue@ope=
nvpn=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention=
: chugly <charlie=2Evigue@openvpn=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojo=
caru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>

--/BzAMrb8620=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, R=C4=83zvan Cojocaru, chu=
gly=2E </p>
<p>Lev Stipakov <strong>uploaded patch set #2</strong> to this =
change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1704?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Code-Review+1 by chugly, Code-Review-1 by R=C4=83zvan Cojoca=
ru</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">route: Don&#39;t delete pre-existing host route to VPN =
server on disconnect<br><br>When a host route to the VPN server already exi=
sts at connect time<br>(e=2Eg=2E a manually configured static route), add_r=
oute3() returns true<br>for both &quot;successfully added&quot; and &quot;a=
lready exists&quot; but discards the<br>per-route RT_ADDED bit, since it op=
erates on a local struct route_ipv4=2E<br>The caller in redirect_default_ro=
ute_to_vpn() then sets RL_DID_LOCAL<br>unconditionally, and on disconnect u=
ndo_redirect_default_route_to_vpn()<br>asks del_route3() to delete it -- wh=
ich forces RT_ADDED on a fresh struct,<br>bypassing delete_route()&#39;s pr=
otective guard=2E The result: the pre-existing<br>route gets removed=2E<br>=
<br>Change add_route3() to return RTA_SUCCESS / RTA_EEXIST / RTA_ERROR by<b=
r>inspecting the local struct&#39;s RT_ADDED bit after add_route()=2E Only =
set<br>RL_DID_LOCAL on RTA_SUCCESS so a pre-existing route survives disconn=
ect=2E<br>Apply the same fix to the DHCP/DNS bypass routes via a new<br>rou=
te_bypass=2Ebypass_added bitmask so each entry is only deleted on undo<br>i=
f we added it=2E<br><br>GitHub: #970<br><br>Change-Id: I21d782780b7f89b3061=
dd97500589a24415afc23<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&=
gt;<br>---<br>M src/openvpn/route=2Ec<br>M src/openvpn/route=2Eh<br>2 files=
 changed, 41 insertions(+), 19 deletions(-)<br><br></pre><pre class=3D"bloc=
ks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git =
pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/04/1704/2</pre=
><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><s=
pan>diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec</span><br><s=
pan>index 5f192fb=2E=2E28a2b66 100644</span><br><span>--- a/src/openvpn/rou=
te=2Ec</span><br><span>+++ b/src/openvpn/route=2Ec</span><br><span>@@ -882,=
7 +882,10 @@</span><br><span>     return ret;</span><br><span> }</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-static bool</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Returns RTA_SUCCESS=
, RTA_EEXIST or RTA_ERROR=2E RTA_EEXIST means the</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * route was already present in the system an=
d was not added by us; the</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * caller must not delete it on undo=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static int</span><br><span> add_route3(in_add=
r_t network, in_addr_t netmask, in_addr_t gateway, const struct tuntap *tt,=
</span><br><span>            unsigned int flags, const struct route_gateway=
_info *rgi, const struct env_set *es,</span><br><span>            openvpn_n=
et_ctx_t *ctx)</span><br><span>@@ -894,7 +897,11 @@</span><br><span>     r=
=2Enetwork =3D network;</span><br><span>     r=2Enetmask =3D netmask;</span=
><br><span>     r=2Egateway =3D gateway;</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    return add_route(&amp;r, tt, flags, rgi, es, ctx);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!add_route(&a=
mp;r, tt, flags, rgi, es, ctx))</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      return RTA_ERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return=
 (r=2Eflags &amp; RT_ADDED) ? RTA_SUCCESS : RTA_EEXIST;</span><br><span> }<=
/span><br><span> </span><br><span> static void</span><br><span>@@ -913,39 +=
920,44 @@</span><br><span> }</span><br><span> </span><br><span> static bool=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-add_bypass_routes(con=
st struct route_bypass *rb, in_addr_t gateway,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+add_bypass_routes(struct route_bypass *rb, in_ad=
dr_t gateway,</span><br><span>                   const struct tuntap *tt, u=
nsigned int flags,</span><br><span>                   const struct route_ga=
teway_info *rgi,</span><br><span>                   const struct env_set *e=
s, openvpn_net_ctx_t *ctx)</span><br><span> {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    int ret =3D true;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    bool ret =3D true;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    rb-&gt;bypass_added =3D 0;</span><br><span=
>     for (int i =3D 0; i &lt; rb-&gt;n_bypass; ++i)</span><br><span>     {=
</span><br><span>         if (rb-&gt;bypass[i])</span><br><span>         {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-            ret =3D ad=
d_route3(rb-&gt;bypass[i], IPV4_NETMASK_HOST, gateway, tt, flags | ROUTE_RE=
F_GW,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
             rgi, es, ctx)</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                  &amp;&amp; ret;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            int status =3D add_route3(rb-&gt;bypass[i], =
IPV4_NETMASK_HOST, gateway, tt,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                                    flags | ROUTE_REF_GW, rgi, =
es, ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  if (status =3D=3D RTA_SUCCESS)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                rb-&gt;bypass_added |=3D (1u &lt;&lt; i);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            ret =3D (status !=3D RTA=
_ERROR) &amp;&amp; ret;</span><br><span>         }</span><br><span>     }</=
span><br><span>     return ret;</span><br><span> }</span><br><span> </span>=
<br><span> static void</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-del_bypass_routes(const struct route_bypass *rb, in_addr_t gateway,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+del_bypass_routes(struct r=
oute_bypass *rb, in_addr_t gateway,</span><br><span>                   cons=
t struct tuntap *tt, unsigned int flags,</span><br><span>                  =
 const struct route_gateway_info *rgi,</span><br><span>                   c=
onst struct env_set *es, openvpn_net_ctx_t *ctx)</span><br><span> {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    int i;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    for (i =3D 0; i &lt; rb-&gt;n_bypass=
; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int =
i =3D 0; i &lt; rb-&gt;n_bypass; ++i)</span><br><span>     {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        if (rb-&gt;bypass[i])</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        if (rb-&gt;bypass[=
i] &amp;&amp; (rb-&gt;bypass_added &amp; (1u &lt;&lt; i)))</span><br><span>=
         {</span><br><span>             del_route3(rb-&gt;bypass[i], IPV4_N=
ETMASK_HOST, gateway, tt, flags | ROUTE_REF_GW, rgi, es,</span><br><span>  =
                      ctx);</span><br><span>         }</span><br><span>    =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rb-&gt;bypass=
_added =3D 0;</span><br><span> }</span><br><span> </span><br><span> static =
bool</span><br><span>@@ -1000,12 +1012,16 @@</span><br><span>              =
   if ((rl-&gt;spec=2Eflags &amp; RTSA_REMOTE_HOST)</span><br><span>       =
              &amp;&amp; rl-&gt;spec=2Eremote_host !=3D IPV4_INVALID_ADDR)<=
/span><br><span>                 {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                    ret =3D add_route3(rl-&gt;spec=2Eremote_ho=
st, IPV4_NETMASK_HOST, rl-&gt;rgi=2Egateway=2Eaddr,</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                                     tt, fl=
ags | ROUTE_REF_GW, &amp;rl-&gt;rgi, es, ctx);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-                    if (ret)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                    int status =3D add_ro=
ute3(rl-&gt;spec=2Eremote_host, IPV4_NETMASK_HOST,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                                            =
rl-&gt;rgi=2Egateway=2Eaddr, tt, flags | ROUTE_REF_GW,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                                        =
    &amp;rl-&gt;rgi, es, ctx);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                    /* only flag as ours-to-undo when we actuall=
y added it;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
             * a pre-existing route (RTA_EEXIST) must survive disconnect */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
 if (status =3D=3D RTA_SUCCESS)</span><br><span>                     {</spa=
n><br><span>                         rl-&gt;iflags |=3D RL_DID_LOCAL;</span=
><br><span>                     }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                    ret =3D (status !=3D RTA_ERROR);</span><b=
r><span>                 }</span><br><span>                 else</span><br>=
<span>                 {</span><br><span>@@ -1024,13 +1040,15 @@</span><br>=
<span>                 if (rl-&gt;flags &amp; RG_DEF1)</span><br><span>    =
             {</span><br><span>                     /* add new default rout=
e (1st component) */</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
                   ret =3D add_route3(0x00000000, 0x80000000, rl-&gt;spec=
=2Eremote_endpoint, tt, flags,</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-                                     &amp;rl-&gt;rgi, es, ctx)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                    ret=
 =3D (add_route3(0x00000000, 0x80000000, rl-&gt;spec=2Eremote_endpoint, tt,=
 flags,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
                          &amp;rl-&gt;rgi, es, ctx)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                           !=3D RTA_ERROR=
)</span><br><span>                           &amp;&amp; ret;</span><br><spa=
n> </span><br><span>                     /* add new default route (2nd comp=
onent) */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
        ret =3D add_route3(0x80000000, 0x80000000, rl-&gt;spec=2Eremote_end=
point, tt, flags,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
                                 &amp;rl-&gt;rgi, es, ctx)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                    ret =3D (add_rou=
te3(0x80000000, 0x80000000, rl-&gt;spec=2Eremote_endpoint, tt, flags,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                         =
             &amp;rl-&gt;rgi, es, ctx)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                           !=3D RTA_ERROR)</span><br><sp=
an>                           &amp;&amp; ret;</span><br><span>             =
    }</span><br><span>                 else</span><br><span>@@ -1044,7 +106=
2,8 @@</span><br><span>                     }</span><br><span> </span><br><=
span>                     /* add new default route */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    ret =3D add_route3(0, 0=
, rl-&gt;spec=2Eremote_endpoint, tt, flags, &amp;rl-&gt;rgi, es, ctx)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                    ret =
=3D (add_route3(0, 0, rl-&gt;spec=2Eremote_endpoint, tt, flags, &amp;rl-&gt=
;rgi, es, ctx)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                      !=3D RTA_ERROR)</span><br><span>                     =
      &amp;&amp; ret;</span><br><span>                 }</span><br><span>  =
           }</span><br><span>diff --git a/src/openvpn/route=2Eh b/src/openv=
pn/route=2Eh</span><br><span>index 0d33d36=2E=2E3c137d0 100644</span><br><s=
pan>--- a/src/openvpn/route=2Eh</span><br><span>+++ b/src/openvpn/route=2Eh=
</span><br><span>@@ -54,6 +54,9 @@</span><br><span> #define N_ROUTE_BYPASS =
8</span><br><span>     int n_bypass;</span><br><span>     in_addr_t bypass[=
N_ROUTE_BYPASS];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 /* bit i set when bypass[i] was actually added by us (so we may delete</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+     * it on undo); cle=
ared when the route already existed in the system=2E */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    unsigned int bypass_added;</span><b=
r><span> };</span><br><span> </span><br><span> struct route_special_addr</s=
pan><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/1704?usp=3Demail">change 1704</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/1704?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: open=
vpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: I21d782780b7f89b3061dd97500589a244=
15afc23 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1704 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: chugly &lt;charlie=2Evigue@openvpn=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: chugly &lt;charlie=2Evigue@openvpn=2Ecom&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body>=
</html>
--/BzAMrb8620=--


--===============3290109980612207550==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3290109980612207550==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3290109980612207550==--

