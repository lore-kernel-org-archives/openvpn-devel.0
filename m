Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD9A606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 16:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FOucAZah;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AnnTtGNY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MYcf0UsJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Aap4C0Gq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a1gR+iSsckO/3yKumNG1GWEXpXGmvlS1s3PSVXUu7Zc=; b=FOucAZahph+Tq9wjW9DbVS7XKL
	n7PIE9aNVUTbFjkcX73A0YHOWkS8nzBXDFfgPmkF67R2Mqd9G9QikDcUp4j12HqiwLW63VlfjhzIG
	f2NrQQtpGoqO57Mny48co5lkEVeT/mIlKHxi3WYNkpyB27EUL7bkkF2qi1YzUGCEcAC0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXiFF-000000002uO-3Shf;
	Sun, 29 Nov 2026 16:59:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXiFF-000000002uG-0pxu
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:59:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K7r5gcQZCMFDvhO5vIVIvuCyEI/jeMLV5Oon4/tiJ6g=; b=AnnTtGNY2GI4na0IdYwIIv9Qjl
 ONqdgrR6ooMkoYwk2MY6XKla4NHba6aF/agCKTU+EpiVpD0a+D8cVYR8nLkHRq6bQmhmzPyVAEYPo
 bkSOOsKPXHmtY86uJG5ltmxgp88uLtfxUrXQ/FT0txBdWsBX2OlJ+7fqmthSoBThxCjo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K7r5gcQZCMFDvhO5vIVIvuCyEI/jeMLV5Oon4/tiJ6g=; b=MYcf0UsJDOirAU72zKjvxlCU+x
 Q7/Xr4Y8BcaOeEJImlZ+YcCmuuw4eqhjWPmboK1xkJGYXOMh/7ASxWjCZh4gglH8AhdwzJcJNQQPj
 12g9mESO+9lc8eSXob2b+h6qL81ka/D1Z/VQggGOUofJL72lmCtv8QHooBzYPeHTNROg=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXiFD-000000003ht-2wkr for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:59:21 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso68497715e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 08:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795971553; x=1796576353; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=K7r5gcQZCMFDvhO5vIVIvuCyEI/jeMLV5Oon4/tiJ6g=;
 b=Aap4C0GqSlaer6XfTy6Ohh6MQlZzkd7ted6ysda7WLckHR8Pj76axn9LycyZd1fboN
 dZaKrZD9AEBUUKfMmyiqpflEYBvh3sqpLXckbiFS0Eb8m9+7suJhyNVltJZRNpnRd8sW
 7wb964DQTh6kxwo6FdxMn9BwH7ucG0vkregiJUvGYC9bqN8gSjmcMe4pGqh/P/DKt/2g
 RTGcL0m+bPJmtiQwb24FrQiFHBVQXQ9xMIZWRQfHde2iXGSgklIPLtCKH4VAAnPoMafn
 KClckZ+7GSDDZhGDPBoFvCz12tyzLSalaYcPxPIgqWVkB1m80yj5tthoq90K1s2dAWwc
 rnlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795971553; x=1796576353;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=K7r5gcQZCMFDvhO5vIVIvuCyEI/jeMLV5Oon4/tiJ6g=;
 b=HsC+l/vwg13tkg1jPCUvcF9ohTpfvBEcDKvnom/B9ftb+zgxI1XIpIQ+DbVZ1EYDmf
 XfN2cRLWdcAS1ehbh3R5ogIDvH6Hr/NazfljqmW3faPXkOk13t+cvWDpjj9Vb7H/LjH4
 2E+pQCl4cPkCb6h2TSkvTs65fYKh61R/m7+ZHyiXYXMobpxrXgcKLHfJrp5OnZyFytrk
 vhudDOlrQ01BLKsVP/k7ssHjhyHmLmSypZtHMp61X4pplK1ooEN04BjiOcI32+PMh1d5
 6YQjM3ZK5ELT/qQTuCK0iFaOH1SvpVn1Gy0zq+iV1PxXIpauMQBoU5hE/AdaHfJRQNbO
 p9Tw==
X-Gm-Message-State: APuU4Z94eCmYbk8ubFM1jR3jnYxqd3JqzK2JOF89YKMfEFHPVyRH5sLa
 1mWyKjFELuL3a4MpkEDoqtXONysYyYusHALfSYCBfa2+1yRx+pyTqaq0LaEoX7hXOyGicECA+3w
 kdIqfrnKrbgxBL9fNQmvI+NdXjYVDTS44mq2H9sN6ZcvN4SbPjtXxxoA+OiwWEjK5EUfa
X-Gm-Gg: AZFdTZdJp3tT/iRyYXAO1LbDTidZ6xWzcX2ZLHVKVEifB8HNF/q2Y7hCQKsOudYvnU2
 INqMhJ80QgLsO8k/f7wqSMqm8ZrjmYC4GxH8rZWaAKK9ZCJf7AnDxPoz5U6zZ52ka9ddr72zfq2
 s2VYThUFDeKbGMaAji/+qjIKCJpUBBWM5A9EDsP0Di/iWSl47eaDyCsvW1O5H3yvdVLDI6k7Xnf
 P4kb+H93UnVovJGBik88hLk/FbQHrfayShhqYgahTokIUW5H2epi7793WvCgFmuBKnjjxGH/sLY
 kcg5GNNgeQFtz69zPDm9gNNidwgiUPykiD0pR5zUEmn6tGPlU97W/bxIP5TuxeGb9fl/XeVVs6K
 +k7+5tv4IyEUTPtmwHpCw1lYWNmFYhIlpClJiWTuig/wa2VVTf50Ii6QwkFzNm3a8bIwSN+A2KN
 f0QTiYFvWFFpcOtwMc4YiJPv8ibRtXDNzgfUBmlvrcFRuv3pHYgAZcrNnkt3L9RMVnwfFEuo8gC
 ZWLEw3q2xIX20+jH6hxWr5nULq8RhAWDFY2T+o578m+d7HqLVyV487TlQiyggPcusFcBVetlpd3
 UD5mFuIV2F45KNa1ik93+zqsRAR4hxQ1J8aMWBpIcsjSYxm1khh8z9QAZqEwpWaSxZeEKl4fhdI
 eH3STUR/3W+TOdxjxUVw9fmQs/MWdeA22UP3N53wgEUYRUcImdPJuH8I08rT4i+kcRZm+G6V8G4
 FwlKiUn9a9wd/r3fw1P7Zl3BcS98KoQQTs+XOI
X-Received: by 2002:a05:600c:a085:b0:4a2:526b:d410 with SMTP id
 5b1f17b1804b1-4bb8881092bmr630314295e9.13.1795971553000; 
 Sun, 29 Nov 2026 08:59:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906817ccsm539189895e9.5.2026.11.29.08.59.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 08:59:12 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 16:59:11 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea016
X-Gerrit-Change-Number: 2362
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2362?usp=email>
X-Gerrit-Commit: 302d7922923509cccc912622c6a523de6119510b
In-Reply-To: <gerrit.1795790938000.Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea016@gerrit.openvpn.net>
References: <gerrit.1795790938000.Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea016@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1NzkwOTM4MDAwLklhNjczMWY0ZThlYmU4YjVhYzc4ZWMxNzA0NWI1MTViNmNjOWVhMDE2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <caf3fe4790ccdca36d375edece957cb32862145f-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXiFD-000000003ht-2wkr
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: openvpn: unload
 providers before freeing the options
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
Content-Type: multipart/mixed; boundary="===============0888708445060758907=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0888708445060758907==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="o+y5egJUlZM="; charset=UTF-8

--o+y5egJUlZM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2362?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: openvpn: unload prov=
iders before freeing the options
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

openvpn: unload providers before freeing the options

u=
ninit_early() passes the --providers names to crypto_unload_provider(),
but=
 uninit_options() has already freed them along with the options gc=2E
Call =
uninit_early() first=2E

Change-Id: Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea0=
16
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank L=
ichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2362
Message-Id: <20261127181312=2E25173-1-gert@greenie=
=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42097=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/openvpn/openvpn=2Ec
1 file changed, 1 insertion(+), =
1 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/62/2362/2

diff --git a/src/openvpn/openvpn=2Ec b/src/openvpn/openv=
pn=2Ec
index 2278266=2E=2Ed9a7c85 100644
--- a/src/openvpn/openvpn=2Ec
+++ =
b/src/openvpn/openvpn=2Ec
@@ -330,9 +330,9 @@
             } while (signal_=
reset(c=2Esig, SIGUSR1) =3D=3D SIGUSR1);
 
             env_set_destroy(c=
=2Ees);
+            uninit_early(&c);
             uninit_options(&c=2Eopt=
ions);
             gc_reset(&c=2Egc);
-            uninit_early(&c);
     =
    } while (signal_reset(c=2Esig, SIGHUP) =3D=3D SIGHUP);
     }
 

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2362?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia6731f4e8ebe8b5ac78ec=
17045b515b6cc9ea016
Gerrit-Change-Number: 2362
Gerrit-PatchSet: 2
Gerrit-Ow=
ner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank=
@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>

--o+y5egJUlZM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2362?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">openvpn: unload providers before freeing the options<br><br>uninit_earl=
y() passes the --providers names to crypto_unload_provider(),<br>but uninit=
_options() has already freed them along with the options gc=2E<br>Call unin=
it_early() first=2E<br><br>Change-Id: Ia6731f4e8ebe8b5ac78ec17045b515b6cc9e=
a016<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Ack=
ed-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2362<br>Message-Id: &lt;20261127181=
312=2E25173-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archiv=
e=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42097=2Ehtml<br>Signed-o=
ff-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn=
/openvpn=2Ec<br>1 file changed, 1 insertion(+), 1 deletion(-)<br><br></pre>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/62/2362/2</pre><pre style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;"><span>diff --git a/src/openvpn/openvpn=2Ec b/src/openvpn/op=
envpn=2Ec</span><br><span>index 2278266=2E=2Ed9a7c85 100644</span><br><span=
>--- a/src/openvpn/openvpn=2Ec</span><br><span>+++ b/src/openvpn/openvpn=2E=
c</span><br><span>@@ -330,9 +330,9 @@</span><br><span>             } while =
(signal_reset(c=2Esig, SIGUSR1) =3D=3D SIGUSR1);</span><br><span> </span><b=
r><span>             env_set_destroy(c=2Ees);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            uninit_early(&amp;c);</span><br><span=
>             uninit_options(&amp;c=2Eoptions);</span><br><span>           =
  gc_reset(&amp;c=2Egc);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-            uninit_early(&amp;c);</span><br><span>         } while (sign=
al_reset(c=2Esig, SIGHUP) =3D=3D SIGHUP);</span><br><span>     }</span><br>=
</pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2362?usp=3Demail">change 2362</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2362?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea016=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2362 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: F=
rank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2E=
net&gt; </div>

</body></html>
--o+y5egJUlZM=--


--===============0888708445060758907==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0888708445060758907==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0888708445060758907==--

