Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD091606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UW4sFB+E;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EtnCKn1r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BbG1aX/E;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZYR7ska6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZqM1rOgK2WwUZ38ZfVZhov6GeSSNygK2XtrlADw3LUc=; b=UW4sFB+E8oj5UNxHfwRpjnuPA1
	Dsh7sNhxzNivPOGt6yYOAGdmaDAx5BKCql4piaZFxq99bGXyadflFKlxFr7R84SBxy7tc2tYQhsy+
	EytYTtTQ8kINutUfGcEiVPlw2vLY6vPftBvEvNUmuxRnOD0pDUID3bdDUvuhm23PGf5M=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfc5E-0000000047A-2WHc;
	Mon, 21 Dec 2026 12:01:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfc5D-0000000046t-1BH2
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:01:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FdkZYPPQ91OHhD+tsyCO7ttXBsT1tQ27XSkl1hQHbOY=; b=EtnCKn1r66uXCzCgCrXH4ue2ay
 4ENtquRCRXtzaBkglZbs4vGRtHdeh3/MOsKxajeYpKFGO4zL4QHh+FpF/MeX6QZDjytkxhes9H7jC
 DjsbxrP0e+Kwq/hDh2vKMAWxBWnzq1178SnfgRRATxKznn3JmUoel0oFVSKjnUS6JDBI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FdkZYPPQ91OHhD+tsyCO7ttXBsT1tQ27XSkl1hQHbOY=; b=BbG1aX/EXasNrvh/jRgJD7o/Xn
 gdz2G1qKL9VnjX4XdsJ/sKJWpaiTT+o3FPPUzKjPkFvb3C1wmDH/nn87cv1iG/xU7Gn/W+DQfxnOu
 kZb7b2QZI6P2rVPsAhEZnKBmstVqOCq5o6s+GR+lpbNqSSg6zv51YFCfHcAh+M318Vr4=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfc5B-000000000a7-20WO for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:01:39 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so36893515e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 04:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797854491; x=1798459291; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FdkZYPPQ91OHhD+tsyCO7ttXBsT1tQ27XSkl1hQHbOY=;
 b=ZYR7ska6eHIuDhazRwSCLh5xtQI+jNGmAiz8cOCT3OkOKtxTagGpmZQcMPm1Us+XTM
 +5zw0tN568J/Nc8VI+PpgGMNPOHfdOGoNoq3LfkKPbWLQYGYC93hgueAcFEXmeiUxDmB
 Ma9bzDYWvFEJGPsw8+4saqRlmfYFaEWgYPMcUHiMNEuV6LINpGhn4AM2Bimz/7iCzv7L
 /Pc7oqgYtQ5JXEi8pa72KOyLpHhyaYWS7PKfi6MJx8zSYboKKbbxiCfAekIaAhSCaVnJ
 7XUFDYXLkSQlQYRZsiEMSR/3uivnWZkHvWLXPujIJ9REXoFi8CC/z6St8TKD0N3YPjWj
 VSHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854491; x=1798459291;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FdkZYPPQ91OHhD+tsyCO7ttXBsT1tQ27XSkl1hQHbOY=;
 b=IYnihc8z+dMAjre5/NsOhRHh0Qk3N2tIh8jo1Kq3/CzYfi8rlbFdnOnPsXvUjHIp8+
 hqXd3Itqth+96KV95CfXmcfMLHye+g4glMfwBhP49DNQzLtKDjwodNnx27RdL2Rhuy2z
 uio7yPBxi5GaDF4MpN0UMSwJZu5MRXv6MKvPLhxxdW41ArXZwlYckare8RuVcp0zvkSA
 GsU+azSMOmg8SN5sPt40dH66/380Wh1BpzMwLcuamkJ84QBdQ9M5jU7YStnT9dSB0tPE
 j4gdYg1Z4MGhfw46ksmO+qhhFbu0WUf6sA5sLGtXMUgOxb2HaKtK4vAveqe79Xlkxfmj
 g06w==
X-Gm-Message-State: AB4q+uHwYysbt1hpySonLWTUkz5Pfj7nKzkcpTZxGEi+Q6ifIVqIpjtu
 YbF4QZtkMXaLCuTq5vv5ZcNNZkFEZLcgMpl3Ev1fGNRxqEBPE0bS0mgx7PF7/o6Hdx/J0oP44x6
 kJVr4a/1PkfQCtw9jG9cATBv8oRVFQRrlddse0lQTQF0xR04hR3lT72u/B48fVk2pseO/C3xYXK
 8KYdNktQ==
X-Gm-Gg: AZFdTZexEDoOr5/PtQ6l4QgaxVq+cUqblfS1v1A/+WYBQPVQxRRDEv6SNiroRPu5oPQ
 rAS2TYGXgsQ4OpKH3+aW94qtHzey11BjRW/Vp6lRcm6wk+x2N+QHmT+y+91iMkMTom0mqLkg8e1
 LL4bMbe9xXcVtq/f96SMROd4IZNVV/bTDvOIloJtkI2K9nWvJVGG3a9WVaLWIbGueMBGgoK/ElZ
 hfVrtyd88/lJ9GozyPvbfuuRBVlcYdN+y1GZBuWmBEDHrsLVCIphsJwM8ezokDiFjpQck1TMWlc
 8CE0HDPI1vy/bfxEG9wSPqqg9PPv2swi+2JBv0s7CgEaku9N9IEWXpuPLKO+elcn6+vXIOhAnVV
 lHfmmUNARtU/CKdy7K69nGRv/MqlxWotu7ujLcu7GG5lSgvGIMYxb+zxvbP+OyXb/TQqBkaigHn
 pzzDRBJ/vEtsBD8+3aClq9AFMlxj4Pu43CxWdENtKdRGZlcNkZKhvpzRmq05fjlpn/s7k73faqv
 nZZFZtPLUtuUvKTz84vZThBF5WXqHFVJYzQfO3Twt/sj5EfBwZyhRtePRGv8626EVJ0Du5hQJNX
 IKZiC5cz2Lqoj7FKw0XFnFGn9w3qw5jvoHfxrf0rbFPittleWycu8PztwtRlrIiO3fJOUwgCOfC
 N3vW+WiVhBPDWhwmz6YLYbkaG2tp7Y4HZu0HP9KXqbaO6Xn+eEU/nKZ0ngs6+J06R8FVr36D4iz
 iSWnN2qnCPUlcRxtKzvZERVQag6W3ViS77MrhdIw==
X-Received: by 2002:a05:600c:3e11:b0:4bd:ca2d:63f9 with SMTP id
 5b1f17b1804b1-4bdca2d6687mr17206925e9.11.1797854490625; 
 Mon, 21 Dec 2026 04:01:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0d5ec9fsm191864585e9.0.2026.12.21.04.01.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:01:29 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 12:01:27 +0000
To: Farshid Rezaiyan <farshidrezaiyan@gmail.com>,
 Ralf Lici <ralf@mandelbit.com>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic667de6f830fa86e2842f1da2820e1250b9d6054
X-Gerrit-Change-Number: 2350
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2350?usp=email>
X-Gerrit-Commit: 730aacbb59552c8e250cae96b8cb503b402f5049
In-Reply-To: <gerrit.1795687157000.Ic667de6f830fa86e2842f1da2820e1250b9d6054@gerrit.openvpn.net>
References: <gerrit.1795687157000.Ic667de6f830fa86e2842f1da2820e1250b9d6054@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njg3MTU3MDAwLkljNjY3ZGU2ZjgzMGZhODZlMjg0MmYxZGEyODIwZTEyNTBiOWQ2MDU0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <86bbff081b89509fa49a8dbefaf1ae56380cb33c-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfc5B-000000000a7-20WO
Subject: [Openvpn-devel] [S] Change in openvpn[master]: multi: call
 client-disconnect handlers when late client setup fails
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com,
 farshidrezaiyan@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3734086636356309151=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3734086636356309151==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UkFuF4Z/jb0="; charset=UTF-8

--UkFuF4Z/jb0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Farshid Rezaiyan=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
50?usp=3Demail )

The following approvals got outdated and were removed:
Co=
de-Review+2 by Ralf Lici


Change subject: multi: call client-disconnect ha=
ndlers when late client setup fails
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

multi: call client-disconnect handlers when late cli=
ent setup fails

multi_client_connect_late_setup() is only reached after al=
l
client-connect handlers (scripts and plugins) have succeeded=2E It sets
t=
he state to CAS_CONNECT_DONE and then downgrades it to CAS_FAILED if
settin=
g the protocol options, adding the DCO peer or generating the
data channel =
keys fails=2E

multi_close_instance() only calls the client-disconnect hand=
lers for
instances in state CAS_CONNECT_DONE, so for such a client the
clie=
nt-connect handlers have run but client-disconnect never does=2E
Anything t=
hat pairs the two calls gets out of sync=2E For example, a
RADIUS accountin=
g plugin that sends Accounting-Start on connect and
Accounting-Stop on disc=
onnect keeps the session open forever=2E

This is easy to hit with DCO on L=
inux and TCP: if the client closes
the TCP connection while a client-connec=
t handler is running, the
kernel refuses to attach the socket ("provided TC=
P socket is not in
ESTABLISHED state") and dco_multi_add_new_peer() fails=
=2E

Remember in the new did_client_connect flag that a client-connect
plug=
in or script was called with success=2E This is the case if one is
defined,=
 because multi_client_connect_late_setup() is only reached
when all client-=
connect handlers have succeeded=2E
multi_close_instance() then also calls t=
he disconnect handlers for an
instance in CAS_FAILED that has this flag set=
=2E So they run on instance
shutdown and exactly once, as for any other cli=
ent, and only after a
successful client-connect=2E

GitHub: closes OpenVPN/=
openvpn#1155
Change-Id: Ic667de6f830fa86e2842f1da2820e1250b9d6054
Signed-of=
f-by: Farshid Rezaiyan <farshidrezaiyan@gmail=2Ecom>
Acked-by: Ralf Lici <r=
alf@mandelbit=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2350
Message-Id: <20261126101550=2E28784-1-gert@greenie=2Emuc=2Ede>
URL: h=
ttps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg=
42060=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M sr=
c/openvpn/multi=2Ec
M src/openvpn/multi=2Eh
2 files changed, 16 insertions(=
+), 1 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn r=
efs/changes/50/2350/2

diff --git a/src/openvpn/multi=2Ec b/src/openvpn/mul=
ti=2Ec
index e417226=2E=2E43916a2 100644
--- a/src/openvpn/multi=2Ec
+++ b/=
src/openvpn/multi=2Ec
@@ -723,7 +723,10 @@
     set_cc_config(mi, NULL);
 #=
endif
 
-    if (mi->context=2Ec2=2Etls_multi->multi_state >=3D CAS_CONNECT=
_DONE)
+    /* A client that failed in multi_client_connect_late_setup() is=
 in
+     * CAS_FAILED, but its client-connect handlers did succeed */
+   =
 if (mi->context=2Ec2=2Etls_multi->multi_state >=3D CAS_CONNECT_DONE
+     =
   || (mi->did_client_connect && mi->context=2Ec2=2Etls_multi->multi_state =
=3D=3D CAS_FAILED))
     {
         multi_client_disconnect_script(mi);
   =
  }
@@ -2420,6 +2423,15 @@
     /* set context-level authentication flag */=

     mi->context=2Ec2=2Etls_multi->multi_state =3D CAS_CONNECT_DONE;
 
+  =
  /* We only get here if all client-connect handlers succeeded, so a
+     =
* defined client-connect plugin or script has been called with
+     * succ=
ess=2E Remember this, as the steps below may still set
+     * CAS_FAILED, =
and the client-disconnect handlers must then be called
+     * when the ins=
tance is closed=2E */
+    mi->did_client_connect =3D plugin_defined(mi->co=
ntext=2Eplugins, OPENVPN_PLUGIN_CLIENT_CONNECT)
+                          =
   || plugin_defined(mi->context=2Eplugins, OPENVPN_PLUGIN_CLIENT_CONNECT_V=
2)
+                             || mi->context=2Eoptions=2Eclient_connect_=
script !=3D NULL;
+
     /* Since dco-win maintains iroute routing table (s=
ubnet -> peer),
      * peer must be added before iroutes=2E For other plat=
forms it doesn't matter=2E */
 
diff --git a/src/openvpn/multi=2Eh b/src/op=
envpn/multi=2Eh
index ecc7158=2E=2E0d912c5 100644
--- a/src/openvpn/multi=
=2Eh
+++ b/src/openvpn/multi=2Eh
@@ -145,6 +145,9 @@
     struct buffer_lis=
t *cc_config;
 #endif
     bool did_iroutes;
+    /** a client-connect plug=
in or script was called and succeeded, so
+     * client-disconnect must be=
 called when the instance is closed */
+    bool did_client_connect;
     i=
nt n_clients_delta;    /* added to multi_context=2En_clients when instance =
is closed */
 
     struct context context; /**< The context structure stor=
ing state

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
50?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpat=
chset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic667=
de6f830fa86e2842f1da2820e1250b9d6054
Gerrit-Change-Number: 2350
Gerrit-Patc=
hSet: 2
Gerrit-Owner: Farshid Rezaiyan <farshidrezaiyan@gmail=2Ecom>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf =
Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>

--UkFuF4Z/jb0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fars=
hid Rezaiyan=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2350?usp=3Demail">View Change</a></p><p>The following approvals got outdat=
ed and were removed:
Code-Review+2 by Ralf Lici</p><pre class=3D"blocks" st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;">multi: cal=
l client-disconnect handlers when late client setup fails<br><br>multi_clie=
nt_connect_late_setup() is only reached after all<br>client-connect handler=
s (scripts and plugins) have succeeded=2E It sets<br>the state to CAS_CONNE=
CT_DONE and then downgrades it to CAS_FAILED if<br>setting the protocol opt=
ions, adding the DCO peer or generating the<br>data channel keys fails=2E<b=
r><br>multi_close_instance() only calls the client-disconnect handlers for<=
br>instances in state CAS_CONNECT_DONE, so for such a client the<br>client-=
connect handlers have run but client-disconnect never does=2E<br>Anything t=
hat pairs the two calls gets out of sync=2E For example, a<br>RADIUS accoun=
ting plugin that sends Accounting-Start on connect and<br>Accounting-Stop o=
n disconnect keeps the session open forever=2E<br><br>This is easy to hit w=
ith DCO on Linux and TCP: if the client closes<br>the TCP connection while =
a client-connect handler is running, the<br>kernel refuses to attach the so=
cket (&quot;provided TCP socket is not in<br>ESTABLISHED state&quot;) and d=
co_multi_add_new_peer() fails=2E<br><br>Remember in the new did_client_conn=
ect flag that a client-connect<br>plugin or script was called with success=
=2E This is the case if one is<br>defined, because multi_client_connect_lat=
e_setup() is only reached<br>when all client-connect handlers have succeede=
d=2E<br>multi_close_instance() then also calls the disconnect handlers for =
an<br>instance in CAS_FAILED that has this flag set=2E So they run on insta=
nce<br>shutdown and exactly once, as for any other client, and only after a=
<br>successful client-connect=2E<br><br>GitHub: closes OpenVPN/openvpn#1155=
<br>Change-Id: Ic667de6f830fa86e2842f1da2820e1250b9d6054<br>Signed-off-by: =
Farshid Rezaiyan &lt;farshidrezaiyan@gmail=2Ecom&gt;<br>Acked-by: Ralf Lici=
 &lt;ralf@mandelbit=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2350<br>Message-Id: &lt;20261126101550=2E28784-1-gert@greenie=
=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@list=
s=2Esourceforge=2Enet/msg42060=2Ehtml<br>Signed-off-by: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/multi=2Ec<br>M src/openvp=
n/multi=2Eh<br>2 files changed, 16 insertions(+), 1 deletion(-)<br><br></pr=
e><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/ch=
anges/50/2350/2</pre><pre style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;"><span>diff --git a/src/openvpn/multi=2Ec b/src/openvpn/mu=
lti=2Ec</span><br><span>index e417226=2E=2E43916a2 100644</span><br><span>-=
-- a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/openvpn/multi=2Ec</spa=
n><br><span>@@ -723,7 +723,10 @@</span><br><span>     set_cc_config(mi, NUL=
L);</span><br><span> #endif</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    if (mi-&gt;context=2Ec2=2Etls_multi-&gt;multi_s=
tate &gt;=3D CAS_CONNECT_DONE)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* A client that failed in multi_client_connect_late_setup()=
 is in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * CAS_FA=
ILED, but its client-connect handlers did succeed */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (mi-&gt;context=2Ec2=2Etls_multi-&=
gt;multi_state &gt;=3D CAS_CONNECT_DONE</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        || (mi-&gt;did_client_connect &amp;&amp; mi-&gt=
;context=2Ec2=2Etls_multi-&gt;multi_state =3D=3D CAS_FAILED))</span><br><sp=
an>     {</span><br><span>         multi_client_disconnect_script(mi);</spa=
n><br><span>     }</span><br><span>@@ -2420,6 +2423,15 @@</span><br><span> =
    /* set context-level authentication flag */</span><br><span>     mi-&gt=
;context=2Ec2=2Etls_multi-&gt;multi_state =3D CAS_CONNECT_DONE;</span><br><=
span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* We onl=
y get here if all client-connect handlers succeeded, so a</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+     * defined client-connect plugin =
or script has been called with</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+     * success=2E Remember this, as the steps below may still se=
t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * CAS_FAILED,=
 and the client-disconnect handlers must then be called</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+     * when the instance is closed=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mi-&gt;did_cli=
ent_connect =3D plugin_defined(mi-&gt;context=2Eplugins, OPENVPN_PLUGIN_CLI=
ENT_CONNECT)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
                      || plugin_defined(mi-&gt;context=2Eplugins, OPENVPN_P=
LUGIN_CLIENT_CONNECT_V2)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                             || mi-&gt;context=2Eoptions=2Eclient_conn=
ect_script !=3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span>     /* Since dco-win maintains iroute routing table (su=
bnet -&gt; peer),</span><br><span>      * peer must be added before iroutes=
=2E For other platforms it doesn&#39;t matter=2E */</span><br><span> </span=
><br><span>diff --git a/src/openvpn/multi=2Eh b/src/openvpn/multi=2Eh</span=
><br><span>index ecc7158=2E=2E0d912c5 100644</span><br><span>--- a/src/open=
vpn/multi=2Eh</span><br><span>+++ b/src/openvpn/multi=2Eh</span><br><span>@=
@ -145,6 +145,9 @@</span><br><span>     struct buffer_list *cc_config;</spa=
n><br><span> #endif</span><br><span>     bool did_iroutes;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /** a client-connect plugin or s=
cript was called and succeeded, so</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+     * client-disconnect must be called when the instance is=
 closed */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool =
did_client_connect;</span><br><span>     int n_clients_delta;    /* added t=
o multi_context=2En_clients when instance is closed */</span><br><span> </s=
pan><br><span>     struct context context; /**&lt; The context structure st=
oring state</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2350?usp=3Demail">change 2350</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2350?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ic667de6f830fa86e2=
842f1da2820e1250b9d6054 </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2350 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Farshid Rezaiyan &lt;farshidrezai=
yan@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>

</body></html>
--UkFuF4Z/jb0=--


--===============3734086636356309151==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3734086636356309151==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3734086636356309151==--

