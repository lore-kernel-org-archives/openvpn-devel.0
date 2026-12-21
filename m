Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDEB606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fvKcwe+R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IhQejT59;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=M9t3bgh4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=V/PS2sXR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ClQqAOTPZAxRNua8G/8DRovsHOJEj4pbq/GlnruP67Q=; b=fvKcwe+RA0kx5ZvpH3Vu+wFxrR
	00qK8JQAMrMPeBit8iPo2VexKbNJeGdJ+TaO4SHAdGVlgAtSHar/vxundwIlw53vrZYpal/C/s+8T
	5uAyAPJmn0lunFDI0QT2un2HDnOgTeM/nsJGPDFJzPMhxRM/2Y3U0DkalKzdYxCz1cVE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfc5H-000000003IE-3G63;
	Mon, 21 Dec 2026 12:01:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfc5E-000000003Hn-22aX
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:01:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pdpSgY/oktXAiuHnIjj0FP5XsZ20vlBiLZSBJlEiNLU=; b=IhQejT59g0/XBdd8c6wuLe+Bvo
 NQ6BcpQm3HhR092X+Ol5+s+2uGidNKh8KGhd1FDWypQSTjGl8b9nAEdkZc4W72ARhis7JKOSnZbPu
 psY5qG/percMse9H+fYu601ziTCHJ7E2HVhPR56QvlZcxdgM1SPlhf8DtkRR1lAQy2fc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pdpSgY/oktXAiuHnIjj0FP5XsZ20vlBiLZSBJlEiNLU=; b=M9t3bgh4EX00T5AgM0SOjFJeWa
 X00vyaF7r8QAiKc9yy00fojL80uiJVDq6Px93yvZ5HazRtjuOTglYQQ7LUuBGjxB2t/U6O5qM9DCZ
 UiKUVBJO4YNXh9F8SGVU4RxwS6qyEuyR6ffU/wreFBaBdZQhc2CFHShHoT76QcuVT/Fg=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfc5C-000000000aA-3BDG for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:01:40 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso12120155e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 04:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797854492; x=1798459292; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pdpSgY/oktXAiuHnIjj0FP5XsZ20vlBiLZSBJlEiNLU=;
 b=V/PS2sXRzZAmGkiNObB9yZJY1IscLDPL3VSk3kPR9i0MrmkPy0grHItXhuFZHmRnMN
 MYOsizTrDeBp1s42rf+xhnvlbiLHxJN8GSFEerkJ2frK/roNsHP+tCYHNGD+jEHz2z4p
 8hdWz4LWdw3svR3Rx+xInpOY/dwASPnjEy6Vbq/CcEehOJhv/8DN5r3IX39u3UTfpeC8
 jJJkXCyB57BjsH3fGhUM0OuviaUb8Oh1KWCV7gEoqAbFHAp59bUNNGB4mtMd3iiVmHpj
 uFYQwa7PQY7VBgvvncwDOlqKS0hq8aOZUA5RqR9+PDk1iztkUstEH33zha5rhYOposJ8
 h53Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854492; x=1798459292;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pdpSgY/oktXAiuHnIjj0FP5XsZ20vlBiLZSBJlEiNLU=;
 b=atsttrUmd5S0mvfhMYa4nsj6Hk8NQqzAwCPwX2flYM8Q22TrtgXnACyiYl+rwn87BS
 4iopGr4FVkOVEVby9mZ+arFSZPs6xR6aHuW1ccYwPqb9SEgwWWa9q9tXso+xLJpQEzDi
 YFSxoCAdtpS6QtzLQgNbD71+/O6mW4Hky45f3pRuc7T7u2idbkFI//7EFCLSiNNSpVCz
 rsdsi+zJty+I6Z0t4MwjDjH7qCMl+zU6ukvJcZYc5QUgdlXp7mpJQBnIlyY/zRHAn4rn
 Ksb1OAs/gQRUSHpc9ICTGkrB2Vndj2w3UeZV4sYKlRnFiny5v+5MU3yr4zf5D9jMORoE
 SI6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFzcDIaJ8Evkr80wd2my9XOwkOvhhW398/igqAIJymrPizNS6ac5r6HoXgIhmkHWOdXqiL4ujfVyPPoqukA@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGh8gFleffkAtq8AimG+eWtpByPrO1Dy6s3f1bTcIBIxb1nEPfy
 hgXsva5S+eoJN0/S09E128s+rYlvyioxn2ZIxZuiab4Yz4rKrAcs1cd6AWxVS+gAM38y8dYA4gv
 XU/NarIgUMaHLztjL/lNftoXtSDnGRsl39c2DlwlQI7eEd9GWUgR+6hIDH5i7+prOwJYX
X-Gm-Gg: AZFdTZdCWUb911YPYTp2SGvTC0T3tyaFGzYqqVFSLT9glRkdUNHIqFBaxcMDKE/sJSz
 wSnO19EIIYmRgh9MXCf2fONSIAVLjm4fx8ichO9BjLhQttPZ6dmZS5lD9AAj6IVFxsLvVrZ80Xv
 BnHuJ6wimBDyXO9+LBKIB+LS8oDycQ/Z2E/hZrj0El7qu2QZd1ngSx8XHB6J6CVkDonS3vJnt6N
 zuCT7xPRpzGYlEEPGGTgNL0NVCmZKaMNGq6EkOPCDQrdVA8Wfla6Lx2otaJd1KDWfqCmiVh40s+
 xKvoreI52CzOSjapo7og6H3wOmNRnbNmn2XeJMyJdInizq4pTtZlkcu6h0m+mHD0CXtqqXZzTcm
 53wKWSCkj4QFf2BC6FBBhJ4Kp/62OyNMO9PVdzfvlyc+HnIsVhsfVW/WFnHPod6pysKzb/CSHYx
 zLoR+17dsQZ9LXUhbJ5GP8/V3EoHS1T6lWD5C4mLJdpEyrZRU77w20Ce+1L77Ygn/VeudAVdw+L
 3oaB9Cyo+0oqX/Pp4VdjzBT80BxwKLTCHTOa30dYvVkuhYr3lRSOiKKi5ES0aqMirzNCSwXFqD5
 aLxE9KQ1nkf2ngQoeF8596V8lb0LxNh3jVyGPgiiK83bhtym2+GUkMYi/eGL1JhSCvVIMtfTFxa
 80PrABqNbGsVbmo9X7eCVlHfIUI90bWFuh1H0sFaWIB/mNCcLFPeBEWpyJxSw8NqpT+SI9c3f4m
 tkAtyAgWrJFwJ9VmAyquKoxo+CLwiwLwQ4xUuIHA==
X-Received: by 2002:a05:600c:1394:b0:4b7:6a8b:9df2 with SMTP id
 5b1f17b1804b1-4bdb25700d7mr122934215e9.25.1797854491895; 
 Mon, 21 Dec 2026 04:01:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm171935675e9.1.2026.12.21.04.01.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:01:31 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 12:01:30 +0000
To: Farshid Rezaiyan <farshidrezaiyan@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic667de6f830fa86e2842f1da2820e1250b9d6054
X-Gerrit-Change-Number: 2350
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2350?usp=email>
X-Gerrit-Commit: 730aacbb59552c8e250cae96b8cb503b402f5049
In-Reply-To: <gerrit.1795687157000.Ic667de6f830fa86e2842f1da2820e1250b9d6054@gerrit.openvpn.net>
References: <gerrit.1795687157000.Ic667de6f830fa86e2842f1da2820e1250b9d6054@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njg3MTU3MDAwLkljNjY3ZGU2ZjgzMGZhODZlMjg0MmYxZGEyODIwZTEyNTBiOWQ2MDU0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <86bbff081b89509fa49a8dbefaf1ae56380cb33c-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfc5C-000000000aA-3BDG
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0576788899036183692=="
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0576788899036183692==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="G3abNzkViqo="; charset=UTF-8

--G3abNzkViqo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2350?usp=3Demail )

Change subject: multi: call client-disconne=
ct handlers when late client setup fails
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

multi: call client-disconnect handlers when la=
te client setup fails

multi_client_connect_late_setup() is only reached af=
ter all
client-connect handlers (scripts and plugins) have succeeded=2E It =
sets
the state to CAS_CONNECT_DONE and then downgrades it to CAS_FAILED if
=
setting the protocol options, adding the DCO peer or generating the
data ch=
annel keys fails=2E

multi_close_instance() only calls the client-disconnec=
t handlers for
instances in state CAS_CONNECT_DONE, so for such a client th=
e
client-connect handlers have run but client-disconnect never does=2E
Anyt=
hing that pairs the two calls gets out of sync=2E For example, a
RADIUS acc=
ounting plugin that sends Accounting-Start on connect and
Accounting-Stop o=
n disconnect keeps the session open forever=2E

This is easy to hit with DC=
O on Linux and TCP: if the client closes
the TCP connection while a client-=
connect handler is running, the
kernel refuses to attach the socket ("provi=
ded TCP socket is not in
ESTABLISHED state") and dco_multi_add_new_peer() f=
ails=2E

Remember in the new did_client_connect flag that a client-connect
=
plugin or script was called with success=2E This is the case if one is
defi=
ned, because multi_client_connect_late_setup() is only reached
when all cli=
ent-connect handlers have succeeded=2E
multi_close_instance() then also cal=
ls the disconnect handlers for an
instance in CAS_FAILED that has this flag=
 set=2E So they run on instance
shutdown and exactly once, as for any other=
 client, and only after a
successful client-connect=2E

GitHub: closes Open=
VPN/openvpn#1155
Change-Id: Ic667de6f830fa86e2842f1da2820e1250b9d6054
Signe=
d-off-by: Farshid Rezaiyan <farshidrezaiyan@gmail=2Ecom>
Acked-by: Ralf Lic=
i <ralf@mandelbit=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2350
Message-Id: <20261126101550=2E28784-1-gert@greenie=2Emuc=2Ede>
UR=
L: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet=
/msg42060=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
=
M src/openvpn/multi=2Ec
M src/openvpn/multi=2Eh
2 files changed, 16 inserti=
ons(+), 1 deletion(-)




diff --git a/src/openvpn/multi=2Ec b/src/openvpn/=
multi=2Ec
index e417226=2E=2E43916a2 100644
--- a/src/openvpn/multi=2Ec
+++=
 b/src/openvpn/multi=2Ec
@@ -723,7 +723,10 @@
     set_cc_config(mi, NULL);=

 #endif
 
-    if (mi->context=2Ec2=2Etls_multi->multi_state >=3D CAS_CONN=
ECT_DONE)
+    /* A client that failed in multi_client_connect_late_setup()=
 is in
+     * CAS_FAILED, but its client-connect handlers did succeed */
+=
    if (mi->context=2Ec2=2Etls_multi->multi_state >=3D CAS_CONNECT_DONE
+  =
      || (mi->did_client_connect && mi->context=2Ec2=2Etls_multi->multi_sta=
te =3D=3D CAS_FAILED))
     {
         multi_client_disconnect_script(mi);
=
     }
@@ -2420,6 +2423,15 @@
     /* set context-level authentication flag=
 */
     mi->context=2Ec2=2Etls_multi->multi_state =3D CAS_CONNECT_DONE;
 
=
+    /* We only get here if all client-connect handlers succeeded, so a
+  =
   * defined client-connect plugin or script has been called with
+     * s=
uccess=2E Remember this, as the steps below may still set
+     * CAS_FAILE=
D, and the client-disconnect handlers must then be called
+     * when the =
instance is closed=2E */
+    mi->did_client_connect =3D plugin_defined(mi-=
>context=2Eplugins, OPENVPN_PLUGIN_CLIENT_CONNECT)
+                       =
      || plugin_defined(mi->context=2Eplugins, OPENVPN_PLUGIN_CLIENT_CONNEC=
T_V2)
+                             || mi->context=2Eoptions=2Eclient_conne=
ct_script !=3D NULL;
+
     /* Since dco-win maintains iroute routing table=
 (subnet -> peer),
      * peer must be added before iroutes=2E For other p=
latforms it doesn't matter=2E */
 
diff --git a/src/openvpn/multi=2Eh b/src=
/openvpn/multi=2Eh
index ecc7158=2E=2E0d912c5 100644
--- a/src/openvpn/mult=
i=2Eh
+++ b/src/openvpn/multi=2Eh
@@ -145,6 +145,9 @@
     struct buffer_li=
st *cc_config;
 #endif
     bool did_iroutes;
+    /** a client-connect plu=
gin or script was called and succeeded, so
+     * client-disconnect must b=
e called when the instance is closed */
+    bool did_client_connect;
     =
int n_clients_delta;    /* added to multi_context=2En_clients when instance=
 is closed */
 
     struct context context; /**< The context structure sto=
ring state

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
350?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merge=
d
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic667de6f=
830fa86e2842f1da2820e1250b9d6054
Gerrit-Change-Number: 2350
Gerrit-PatchSet=
: 2
Gerrit-Owner: Farshid Rezaiyan <farshidrezaiyan@gmail=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici=
 <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>

--G3abNzkViqo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2350?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">multi: call client-disconnect hand=
lers when late client setup fails<br><br>multi_client_connect_late_setup() =
is only reached after all<br>client-connect handlers (scripts and plugins) =
have succeeded=2E It sets<br>the state to CAS_CONNECT_DONE and then downgra=
des it to CAS_FAILED if<br>setting the protocol options, adding the DCO pee=
r or generating the<br>data channel keys fails=2E<br><br>multi_close_instan=
ce() only calls the client-disconnect handlers for<br>instances in state CA=
S_CONNECT_DONE, so for such a client the<br>client-connect handlers have ru=
n but client-disconnect never does=2E<br>Anything that pairs the two calls =
gets out of sync=2E For example, a<br>RADIUS accounting plugin that sends A=
ccounting-Start on connect and<br>Accounting-Stop on disconnect keeps the s=
ession open forever=2E<br><br>This is easy to hit with DCO on Linux and TCP=
: if the client closes<br>the TCP connection while a client-connect handler=
 is running, the<br>kernel refuses to attach the socket (&quot;provided TCP=
 socket is not in<br>ESTABLISHED state&quot;) and dco_multi_add_new_peer() =
fails=2E<br><br>Remember in the new did_client_connect flag that a client-c=
onnect<br>plugin or script was called with success=2E This is the case if o=
ne is<br>defined, because multi_client_connect_late_setup() is only reached=
<br>when all client-connect handlers have succeeded=2E<br>multi_close_insta=
nce() then also calls the disconnect handlers for an<br>instance in CAS_FAI=
LED that has this flag set=2E So they run on instance<br>shutdown and exact=
ly once, as for any other client, and only after a<br>successful client-con=
nect=2E<br><br>GitHub: closes OpenVPN/openvpn#1155<br>Change-Id: Ic667de6f8=
30fa86e2842f1da2820e1250b9d6054<br>Signed-off-by: Farshid Rezaiyan &lt;fars=
hidrezaiyan@gmail=2Ecom&gt;<br>Acked-by: Ralf Lici &lt;ralf@mandelbit=2Ecom=
&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2350<br>Mess=
age-Id: &lt;20261126101550=2E28784-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: ht=
tps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg4=
2060=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<=
br>---<br>M src/openvpn/multi=2Ec<br>M src/openvpn/multi=2Eh<br>2 files cha=
nged, 16 insertions(+), 1 deletion(-)<br><br></pre>
<pre style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/ope=
nvpn/multi=2Ec b/src/openvpn/multi=2Ec</span><br><span>index e417226=2E=2E4=
3916a2 100644</span><br><span>--- a/src/openvpn/multi=2Ec</span><br><span>+=
++ b/src/openvpn/multi=2Ec</span><br><span>@@ -723,7 +723,10 @@</span><br><=
span>     set_cc_config(mi, NULL);</span><br><span> #endif</span><br><span>=
 </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (mi-&gt;conte=
xt=2Ec2=2Etls_multi-&gt;multi_state &gt;=3D CAS_CONNECT_DONE)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    /* A client that failed in mu=
lti_client_connect_late_setup() is in</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+     * CAS_FAILED, but its client-connect handlers did su=
cceed */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (mi-=
&gt;context=2Ec2=2Etls_multi-&gt;multi_state &gt;=3D CAS_CONNECT_DONE</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        || (mi-&gt;did_cl=
ient_connect &amp;&amp; mi-&gt;context=2Ec2=2Etls_multi-&gt;multi_state =3D=
=3D CAS_FAILED))</span><br><span>     {</span><br><span>         multi_clie=
nt_disconnect_script(mi);</span><br><span>     }</span><br><span>@@ -2420,6=
 +2423,15 @@</span><br><span>     /* set context-level authentication flag =
*/</span><br><span>     mi-&gt;context=2Ec2=2Etls_multi-&gt;multi_state =3D=
 CAS_CONNECT_DONE;</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* We only get here if all client-connect handlers suc=
ceeded, so a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * =
defined client-connect plugin or script has been called with</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+     * success=2E Remember this, a=
s the steps below may still set</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+     * CAS_FAILED, and the client-disconnect handlers must then=
 be called</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * wh=
en the instance is closed=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    mi-&gt;did_client_connect =3D plugin_defined(mi-&gt;context=
=2Eplugins, OPENVPN_PLUGIN_CLIENT_CONNECT)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                             || plugin_defined(mi-&g=
t;context=2Eplugins, OPENVPN_PLUGIN_CLIENT_CONNECT_V2)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                             || mi-&gt;c=
ontext=2Eoptions=2Eclient_connect_script !=3D NULL;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     /* Since dco-win ma=
intains iroute routing table (subnet -&gt; peer),</span><br><span>      * p=
eer must be added before iroutes=2E For other platforms it doesn&#39;t matt=
er=2E */</span><br><span> </span><br><span>diff --git a/src/openvpn/multi=
=2Eh b/src/openvpn/multi=2Eh</span><br><span>index ecc7158=2E=2E0d912c5 100=
644</span><br><span>--- a/src/openvpn/multi=2Eh</span><br><span>+++ b/src/o=
penvpn/multi=2Eh</span><br><span>@@ -145,6 +145,9 @@</span><br><span>     s=
truct buffer_list *cc_config;</span><br><span> #endif</span><br><span>     =
bool did_iroutes;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /** a client-connect plugin or script was called and succeeded, so</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * client-disconnect m=
ust be called when the instance is closed */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    bool did_client_connect;</span><br><span>     =
int n_clients_delta;    /* added to multi_context=2En_clients when instance=
 is closed */</span><br><span> </span><br><span>     struct context context=
; /**&lt; The context structure storing state</span><br></pre><p>To view, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2350?usp=3Demail=
">change 2350</a>=2E To unsubscribe, or for help writing mail filters, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings<=
/a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div=
 itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction">=
<link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
350?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></=
div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div s=
tyle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display=
:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Id: Ic667de6f830fa86e2842f1da2820e1250b9d6054 </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Number: 2350 </div>
<div style=3D"display:none"> =
Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Farshi=
d Rezaiyan &lt;farshidrezaiyan@gmail=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mande=
lbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--G3abNzkViqo=--


--===============0576788899036183692==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0576788899036183692==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0576788899036183692==--

