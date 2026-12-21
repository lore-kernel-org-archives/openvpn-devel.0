Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7186071061
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BtvaxrbE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UoEPqS18;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=C+mLaGK1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=C86j3aNU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I+NrQMVjifIy7mCFRh7ENrvKux5lc+zDrQO+TFvPu8Y=; b=BtvaxrbEiBuPPJJX++au5v9nnx
	SsN/Yuml+vqGcOiqXgvKZR1DgJDU/110g7IjtmnJ4Fq7OaqsyTJjhVAUgzmowhkZwm9aAihJXG3tB
	9qmMUU1wQjRt+f2q2l32wcDTKORhCyiYYlJ1Q944Iz94R4ugZ8xHv9erU7OGRBnE1mho=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfhJg-000000002H0-1PGJ;
	Mon, 21 Dec 2026 17:36:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfhJf-000000002Gs-0PWe
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:36:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=H8DIufCChJq3aCuhylBdnusa3mmvwMMeHYAAbVdpBqQ=; b=UoEPqS18Qi43v8Q0KQeN6ZB0uT
 0B9jfqjIgrVDs0VMRQEi3Jntkgj7Wj6aOocynh7fPHluIDOwseeqwdu9nCZ7qjkElD0n9+aiRwRz/
 myMI+Exgq6Pu1ToI2XBfRaHw9gQULyu/+3AD81N+ETCSxkwTSn3snjIBUlGs3H3o+Wz4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=H8DIufCChJq3aCuhylBdnusa3mmvwMMeHYAAbVdpBqQ=; b=C+mLaGK1MKij436Z9VvlGxPAoA
 Xo54vxL2UHUQTx6u7JF0RxM9IWhyV8iIuW0I33lx+ROLuyu0BaTvei3rR7kWOY+HaKQC+rzLEW5sj
 H276Zzqelv7okVrgY5jcx2o8or+1L4WiXMaEQKGgSBxVm4duQbf8eE39Sruo5ix7OqjU=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfhJb-000000000aA-3Acs for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:36:55 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ee39ea767aso2272868f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 09:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797874605; x=1798479405; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=H8DIufCChJq3aCuhylBdnusa3mmvwMMeHYAAbVdpBqQ=;
 b=C86j3aNUMY0NlXIz77Bivg/rbJHdMNgtS7rxBhlD0c4RgtEnF8Ws8AlWn3vUXawVk8
 yuBTHLxbfVGbVcuQKWyvE715aZ/ByBnok8NvbTbEoMFxTtj/GqwMmp4mJkXU9hZjxggb
 ThqCHJNJLV1CG80AJOel8FFrLt5G1aBDgJgP+8gqZEkH7QfrLb1OcWxk213LlSF+cVzI
 xnNiFQW4sWLr5BqrMjovT56K2hZzQc0johtE8/Dc0GQHZa6fSAzW27cwgUu7kuuP7RwK
 R3DZfg60pGVO3p4FfErMhmZgUpcYfWpkpV2Dgtp6fMNaXsIoaVzkh5VKMptohPBhNsPH
 l8xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797874605; x=1798479405;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=H8DIufCChJq3aCuhylBdnusa3mmvwMMeHYAAbVdpBqQ=;
 b=JxWBmv8Z+h/InkjVaXPMB58vDXPMo8VV5iZ8Y511qfZOzvfHuGN435Kksx55aumX1x
 vY9xNtpQmoffRpLyzrNuswtlwnDB4NLXrfi7h3BFhH2yuTi23XElVNa4b5+ZHG50d3B9
 d6o7hx+07v7VjyT0qvl4Eml7gw4XmkxArwHJ/OQEVBm0ONUkzA9w+oXIYmhPNZjMqNRn
 xSGCLlkeBOimDxv/ZgHr7jwx7p4PLVXWBnwG6zdXwfj5NVHlmxCtkA/Ol16nL+zbmirM
 r1DzywQG4kDF/ZUnQFPI18N9cEeJybZs0hLwTBYi2SUQUi56f0aP34Pwc/0+tKMVmE7l
 Uf4Q==
X-Gm-Message-State: AB4q+uEnLxh93ST8PsgiWoD2l2e6adEF5d32l1RmlUBxsHdOlL4E6S0I
 NY8rTi1CaJJszhbeAybv2lTmyGMvL6P1yHRURbKwOdvYSWVHDiMDm5TxTbJarvV+VoQKvqQy5CL
 8LhljiX3pQGRFLXiz91W90D6rbAElBT9YGomw9sph9vubpB1hmCUJFE/VHO2C2enZpGKU
X-Gm-Gg: AZFdTZcZw/Oh6s9WkCOdtGgNiOoXv0TbL1+DHtSwN0fPJ4esSwJHrwcSTnPTkM9egeX
 caTGGR3MkJZ+bnz6CMbhJrPLjGjl5VgYXufss49HGJvwFpSINreeD52gK4tsn00ooiYX8RHRm2m
 ziT+7V5W0KX6aTR7ZYkGR+KpAr9EFBmxtDdOB3suxAeScgtZLYUQ+sm4A8NN7X0gwuFTFegeL1O
 EnU+nKlCLc7PYEsApPvdNipnAMYRiAvszhpXH8z3otleLtKbsU52DWrV+/9jL4r34ZJ4VV3P7o3
 45mAa3wTzCmMSHat8CZIGERrdfaMiwGo1FdowypBsEswbrTZJ26+iglEZuYRLTLox84177eU+zv
 AvjGkeJIomMNx3VAWAh0/fzy5KLD5p7GVkziRJcF5w33O0QT07lmbF8S7yL8/TQ6Hg2q3symDyU
 CBY+mfmd5MfDm14EPHR/L1Fe525i1jQDXJI/hxTF7Bb/rydjVcjrdTfRRD4MsTLv7IEiiERp7Xn
 vqzkVKgs25xsjPoZgNj1nGn0tY/FEaZpSg5jKelFhl3SLG742dctXmk2NsP2/sUS8rS+80Sw3tK
 QFtgWrIAQGw9/HcDitfUewraM6Hzm3CQqFGwsCNzd9eCmH92xeE/UTazy4/IYVtQk3ndT+OYgMi
 Wpa7NuOIPN1MFx8uADfv8ZaKROfYE/HhllDsrAnJwb+hfN8hfvUjHe9KccY7BtTs8wW1mmVz9iB
 xdyWZSn5IhbteFmesUpQ1wqV3yLSal0Cga92syIQ==
X-Received: by 2002:a05:6000:1861:b0:4ef:a931:2d12 with SMTP id
 ffacd0b85a97d-4efa931309fmr7703895f8f.47.1797874604905; 
 Mon, 21 Dec 2026 09:36:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff4c22bf5sm2493499f8f.54.2026.12.21.09.36.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:36:44 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 17:36:41 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I7bae49d155e53f3233d6d380e1463961b2f75b4b
X-Gerrit-Change-Number: 2454
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2454?usp=email>
X-Gerrit-Commit: 2273dd5631e1d6111db57574942dc9aacae06a6c
In-Reply-To: <gerrit.1797861053000.I7bae49d155e53f3233d6d380e1463961b2f75b4b@gerrit.openvpn.net>
References: <gerrit.1797861053000.I7bae49d155e53f3233d6d380e1463961b2f75b4b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODYxMDUzMDAwLkk3YmFlNDlkMTU1ZTUzZjMyMzNkNmQzODBlMTQ2Mzk2MWIyZjc1YjRiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1428151991808eb131c8731f633d95ce5c5f17a7-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfhJb-000000000aA-3Acs
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Windows: Make sure
 interface indices have type NET_IFINDEX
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
Content-Type: multipart/mixed; boundary="===============7520823372003545254=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7520823372003545254==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HkWBHB5kHlU="; charset=UTF-8

--HkWBHB5kHlU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2454?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: Windows: Make sure interface indices have type NET_=
IFINDEX
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Wind=
ows: Make sure interface indices have type NET_IFINDEX

Fixes some sign con=
version warnings=2E

Change-Id: I7bae49d155e53f3233d6d380e1463961b2f75b4b
S=
igned-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M =2Eclang-fo=
rmat
M include/openvpn-msg=2Eh
M src/openvpn/tun=2Ec
M src/openvpn/wfp_bloc=
k=2Ec
M src/openvpn/wfp_block=2Eh
M src/openvpn/win32=2Ec
6 files changed, =
11 insertions(+), 10 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet=
:29418/openvpn refs/changes/54/2454/2

diff --git a/=2Eclang-format b/=2Ecl=
ang-format
index 23d224b=2E=2E11a496b 100644
--- a/=2Eclang-format
+++ b/=
=2Eclang-format
@@ -49,6 +49,7 @@
 TabWidth: '4'
 TypeNames:
   - 'DWORD'
+=
  - 'NET_IFINDEX'
   - 'STACK_OF'
 TypenameMacros: ['STACK_OF']
 UseTab: Ne=
ver
diff --git a/include/openvpn-msg=2Eh b/include/openvpn-msg=2Eh
index 9f=
0c9ce=2E=2Ece094cf 100644
--- a/include/openvpn-msg=2Eh
+++ b/include/openv=
pn-msg=2Eh
@@ -66,8 +66,8 @@
 
 typedef struct
 {
-#define TUN_ADAPTER_INDE=
X_INVALID ((DWORD)-1)
-    DWORD index;
+#define TUN_ADAPTER_INDEX_INVALID =
((NET_IFINDEX)-1)
+    NET_IFINDEX index;
     char name[256];
 } interface=
_t;
 
diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index 904f3b5=
=2E=2Ecfe3e84 100644
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=2Ec
@@=
 -101,7 +101,7 @@
 static void netsh_ifconfig(const struct tuntap_options *=
to, DWORD adapter_index, const in_addr_t ip,
                            co=
nst in_addr_t netmask, const unsigned int flags);
 
-static void windows_se=
t_mtu(const int iface_index, const ADDRESS_FAMILY family, const int mtu);
+=
static void windows_set_mtu(const NET_IFINDEX iface_index, const ADDRESS_FA=
MILY family, const int mtu);
 
 static void netsh_set_dns6_servers(const st=
ruct in6_addr *addr_list, const unsigned int addr_len,
                    =
                DWORD adapter_index);
@@ -5323,7 +5323,7 @@
 }
 
 static vo=
id
-windows_set_mtu(const int iface_index, const ADDRESS_FAMILY family, con=
st int mtu)
+windows_set_mtu(const NET_IFINDEX iface_index, const ADDRESS_F=
AMILY family, const int mtu)
 {
     DWORD err =3D 0;
     MIB_IPINTERFACE_=
ROW ipiface;
@@ -5344,20 +5344,20 @@
         {
             ipiface=2ESite=
PrefixLength =3D 0;
         }
-        ipiface=2ENlMtu =3D mtu;
+        i=
piface=2ENlMtu =3D (ULONG)mtu;
         err =3D SetIpInterfaceEntry(&ipifac=
e);
     }
 
     if (err !=3D NO_ERROR)
     {
         struct gc_arena gc=
 =3D gc_new();
-        msg(M_WARN, "TUN: Setting %s mtu failed: %s [status=
=3D%lu if_index=3D%d]", family_name,
+        msg(M_WARN, "TUN: Setting %s =
mtu failed: %s [status=3D%lu if_index=3D%lu]", family_name,
             st=
rerror_win32(err, &gc), err, iface_index);
         gc_free(&gc);
     }
  =
   else
     {
-        msg(M_INFO, "%s MTU set to %d on interface %d using=
 SetIpInterfaceEntry()", family_name,
+        msg(M_INFO, "%s MTU set to %=
d on interface %lu using SetIpInterfaceEntry()", family_name,
             =
mtu, iface_index);
     }
 }
diff --git a/src/openvpn/wfp_block=2Ec b/src/o=
penvpn/wfp_block=2Ec
index b576899=2E=2E0933ef7 100644
--- a/src/openvpn/wf=
p_block=2Ec
+++ b/src/openvpn/wfp_block=2Ec
@@ -155,7 +155,7 @@
  */
 
 DWO=
RD
-add_wfp_block_filters(HANDLE *engine_handle, int index, const WCHAR *ex=
e_path,
+add_wfp_block_filters(HANDLE *engine_handle, NET_IFINDEX index, co=
nst WCHAR *exe_path,
                       wfp_block_msg_handler_t msg_han=
dler, BOOL dns_only)
 {
     FWPM_SESSION0 session =3D { 0 };
diff --git a/=
src/openvpn/wfp_block=2Eh b/src/openvpn/wfp_block=2Eh
index 8bc093a=2E=2Ea3=
28c58 100644
--- a/src/openvpn/wfp_block=2Eh
+++ b/src/openvpn/wfp_block=2E=
h
@@ -38,7 +38,7 @@
 delete_wfp_block_filters(HANDLE engine);
 
 DWORD
-add=
_wfp_block_filters(HANDLE *engine, int iface_index, const WCHAR *exe_path,
=
+add_wfp_block_filters(HANDLE *engine, NET_IFINDEX iface_index, const WCHAR=
 *exe_path,
                       wfp_block_msg_handler_t msg_handler_call=
back, BOOL dns_only);
 
 /**
diff --git a/src/openvpn/win32=2Ec b/src/openv=
pn/win32=2Ec
index a4ed152=2E=2Ec461162 100644
--- a/src/openvpn/win32=2Ec
=
+++ b/src/openvpn/win32=2Ec
@@ -1220,7 +1220,7 @@
 }
 
 static bool
-win_wf=
p_block_service(bool add, bool dns_only, int index, const HANDLE pipe)
+win=
_wfp_block_service(bool add, bool dns_only, NET_IFINDEX index, const HANDLE=
 pipe)
 {
     bool ret =3D false;
     ack_message_t ack;

-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2454?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: open=
vpn
Gerrit-Branch: master
Gerrit-Change-Id: I7bae49d155e53f3233d6d380e14639=
61b2f75b4b
Gerrit-Change-Number: 2454
Gerrit-PatchSet: 2
Gerrit-Owner: Fran=
k Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=


--HkWBHB5kHlU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld <strong>upl=
oaded patch set #2</strong> to this change=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2454?usp=3Demail">View Change</a></p><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">Windows: Make sure interface indices have type NET_IFINDEX<br><br>Fi=
xes some sign conversion warnings=2E<br><br>Change-Id: I7bae49d155e53f3233d=
6d380e1463961b2f75b4b<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichten=
held=2Ecom&gt;<br>---<br>M =2Eclang-format<br>M include/openvpn-msg=2Eh<br>=
M src/openvpn/tun=2Ec<br>M src/openvpn/wfp_block=2Ec<br>M src/openvpn/wfp_b=
lock=2Eh<br>M src/openvpn/win32=2Ec<br>6 files changed, 11 insertions(+), 1=
0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/54/2454/2</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=2Eclang-f=
ormat b/=2Eclang-format</span><br><span>index 23d224b=2E=2E11a496b 100644</=
span><br><span>--- a/=2Eclang-format</span><br><span>+++ b/=2Eclang-format<=
/span><br><span>@@ -49,6 +49,7 @@</span><br><span> TabWidth: &#39;4&#39;</s=
pan><br><span> TypeNames:</span><br><span>   - &#39;DWORD&#39;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+  - &#39;NET_IFINDEX&#39;</span>=
<br><span>   - &#39;STACK_OF&#39;</span><br><span> TypenameMacros: [&#39;ST=
ACK_OF&#39;]</span><br><span> UseTab: Never</span><br><span>diff --git a/in=
clude/openvpn-msg=2Eh b/include/openvpn-msg=2Eh</span><br><span>index 9f0c9=
ce=2E=2Ece094cf 100644</span><br><span>--- a/include/openvpn-msg=2Eh</span>=
<br><span>+++ b/include/openvpn-msg=2Eh</span><br><span>@@ -66,8 +66,8 @@</=
span><br><span> </span><br><span> typedef struct</span><br><span> {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#define TUN_ADAPTER_INDEX_INV=
ALID ((DWORD)-1)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    D=
WORD index;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define =
TUN_ADAPTER_INDEX_INVALID ((NET_IFINDEX)-1)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    NET_IFINDEX index;</span><br><span>     char na=
me[256];</span><br><span> } interface_t;</span><br><span> </span><br><span>=
diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec</span><br><span>inde=
x 904f3b5=2E=2Ecfe3e84 100644</span><br><span>--- a/src/openvpn/tun=2Ec</sp=
an><br><span>+++ b/src/openvpn/tun=2Ec</span><br><span>@@ -101,7 +101,7 @@<=
/span><br><span> static void netsh_ifconfig(const struct tuntap_options *to=
, DWORD adapter_index, const in_addr_t ip,</span><br><span>                =
            const in_addr_t netmask, const unsigned int flags);</span><br><=
span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-static void win=
dows_set_mtu(const int iface_index, const ADDRESS_FAMILY family, const int =
mtu);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void wi=
ndows_set_mtu(const NET_IFINDEX iface_index, const ADDRESS_FAMILY family, c=
onst int mtu);</span><br><span> </span><br><span> static void netsh_set_dns=
6_servers(const struct in6_addr *addr_list, const unsigned int addr_len,</s=
pan><br><span>                                    DWORD adapter_index);</sp=
an><br><span>@@ -5323,7 +5323,7 @@</span><br><span> }</span><br><span> </sp=
an><br><span> static void</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-windows_set_mtu(const int iface_index, const ADDRESS_FAMILY family, con=
st int mtu)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+windows_=
set_mtu(const NET_IFINDEX iface_index, const ADDRESS_FAMILY family, const i=
nt mtu)</span><br><span> {</span><br><span>     DWORD err =3D 0;</span><br>=
<span>     MIB_IPINTERFACE_ROW ipiface;</span><br><span>@@ -5344,20 +5344,2=
0 @@</span><br><span>         {</span><br><span>             ipiface=2ESite=
PrefixLength =3D 0;</span><br><span>         }</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        ipiface=2ENlMtu =3D mtu;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        ipiface=2ENlMtu =3D (ULONG)mt=
u;</span><br><span>         err =3D SetIpInterfaceEntry(&amp;ipiface);</spa=
n><br><span>     }</span><br><span> </span><br><span>     if (err !=3D NO_E=
RROR)</span><br><span>     {</span><br><span>         struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
msg(M_WARN, &quot;TUN: Setting %s mtu failed: %s [status=3D%lu if_index=3D%=
d]&quot;, family_name,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        msg(M_WARN, &quot;TUN: Setting %s mtu failed: %s [status=3D%lu i=
f_index=3D%lu]&quot;, family_name,</span><br><span>             strerror_wi=
n32(err, &amp;gc), err, iface_index);</span><br><span>         gc_free(&amp=
;gc);</span><br><span>     }</span><br><span>     else</span><br><span>    =
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_INFO,=
 &quot;%s MTU set to %d on interface %d using SetIpInterfaceEntry()&quot;, =
family_name,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 msg(M_INFO, &quot;%s MTU set to %d on interface %lu using SetIpInterfaceEn=
try()&quot;, family_name,</span><br><span>             mtu, iface_index);</=
span><br><span>     }</span><br><span> }</span><br><span>diff --git a/src/o=
penvpn/wfp_block=2Ec b/src/openvpn/wfp_block=2Ec</span><br><span>index b576=
899=2E=2E0933ef7 100644</span><br><span>--- a/src/openvpn/wfp_block=2Ec</sp=
an><br><span>+++ b/src/openvpn/wfp_block=2Ec</span><br><span>@@ -155,7 +155=
,7 @@</span><br><span>  */</span><br><span> </span><br><span> DWORD</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-add_wfp_block_filters(HANDLE =
*engine_handle, int index, const WCHAR *exe_path,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+add_wfp_block_filters(HANDLE *engine_handle, =
NET_IFINDEX index, const WCHAR *exe_path,</span><br><span>                 =
      wfp_block_msg_handler_t msg_handler, BOOL dns_only)</span><br><span> =
{</span><br><span>     FWPM_SESSION0 session =3D { 0 };</span><br><span>dif=
f --git a/src/openvpn/wfp_block=2Eh b/src/openvpn/wfp_block=2Eh</span><br><=
span>index 8bc093a=2E=2Ea328c58 100644</span><br><span>--- a/src/openvpn/wf=
p_block=2Eh</span><br><span>+++ b/src/openvpn/wfp_block=2Eh</span><br><span=
>@@ -38,7 +38,7 @@</span><br><span> delete_wfp_block_filters(HANDLE engine)=
;</span><br><span> </span><br><span> DWORD</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-add_wfp_block_filters(HANDLE *engine, int iface_index,=
 const WCHAR *exe_path,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+add_wfp_block_filters(HANDLE *engine, NET_IFINDEX iface_index, const WC=
HAR *exe_path,</span><br><span>                       wfp_block_msg_handler=
_t msg_handler_callback, BOOL dns_only);</span><br><span> </span><br><span>=
 /**</span><br><span>diff --git a/src/openvpn/win32=2Ec b/src/openvpn/win32=
=2Ec</span><br><span>index a4ed152=2E=2Ec461162 100644</span><br><span>--- =
a/src/openvpn/win32=2Ec</span><br><span>+++ b/src/openvpn/win32=2Ec</span><=
br><span>@@ -1220,7 +1220,7 @@</span><br><span> }</span><br><span> </span><=
br><span> static bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
win_wfp_block_service(bool add, bool dns_only, int index, const HANDLE pipe=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+win_wfp_block_serv=
ice(bool add, bool dns_only, NET_IFINDEX index, const HANDLE pipe)</span><b=
r><span> {</span><br><span>     bool ret =3D false;</span><br><span>     ac=
k_message_t ack;</span><br></pre><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2454?usp=3Demail">change 2454</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2454?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I7bae49d155e5=
3f3233d6d380e1463961b2f75b4b </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2454 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2En=
et&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--HkWBHB5kHlU=--


--===============7520823372003545254==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7520823372003545254==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7520823372003545254==--

