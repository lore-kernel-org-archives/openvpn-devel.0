Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0151C606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gRnlv3ot;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LroIZ+hF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=amj2bAvS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=W6DmQ0F3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=mpMBpV5f5d91RtfKO/vN9JWkOZLWlk6BenAR3LrP3lY=; b=gRnlv3otncvc0TlG3yccipDFda
	pqcY2B7CDRqqbBkRr2iezk8X8pz3//7vtwuW4kBqZn/QMLIwjwe9QZ2/pPNGEJuW56MBbkO7OO3hl
	obo5C/VjXqEi6nNnH1xVKgRMcVxgy0P86MjGWhyGppxJpGzKfZ+Rk2fTI+2qx6mFvVWw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYbJw-000000007VJ-2x4K;
	Wed, 02 Dec 2026 03:47:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYbJv-000000007V8-2jc4
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 03:47:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Nr688aQXfbvTEWwmvGafI86+w5aJqbbN4bIBAvrXM1A=; b=LroIZ+hFVdBI+2jlb3eKGX3QVU
 6feNSsF0ATpXLATzaebgIrEFeBVS0NP/dhy8BCe2m5TY/y/4xz2m9VxQs4iKvN0uTKBP8+2Gy9iVb
 jkP/ntxHzBpmXYdoMZhibv4QFU57HovYX6lIVtjm6gsDA8rp0n8PrjVP1jIvd65ATC+8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Nr688aQXfbvTEWwmvGafI86+w5aJqbbN4bIBAvrXM1A=; b=amj2bAvS3xNKg0y2hUS5D00NDu
 vJxHeuNHLhBz3wgiuIxDZHT8kGkkdK8/txq9YJtV98p0YXKmzpdJjW2LjZ2DrvGFQCXKHzMitOAIZ
 r+++v7AzwoJcX+8kfRH3zxf1InTgSUBxmfKPMIdMDQ+YnDfHcDMgF7Fgr+xx4h3FgrQs=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYbJt-000000007Ru-37WU for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 03:47:51 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso153702515e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 19:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796183263; x=1796788063; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Nr688aQXfbvTEWwmvGafI86+w5aJqbbN4bIBAvrXM1A=;
 b=W6DmQ0F3FWscI9+oBLHTx31vXdGF3QCYXRF+a+E/BMhRJx1+5Rhlydq09Q+WCr0FwQ
 vT4+hya6yTMldH+zkg4z34Sqlme/8XQ14KLHJlLQ8MTHbipi004JANvoD0C4KHbijDal
 QzJxTpIm0MUeMvTW/XEhAlENsTCWB4eKob0nJkjKbI29ceWCY2G0iDR0CN8lQyy/eSeC
 N3MfNW8PDIz7qZXaz0WQieFIrGztY7lUz52ucexDJp7EqhS4r3qlygEpg2SWAxbE35e8
 iScdLXHf9TzD8XQhrMwj21ZdFoNpODZvM40VmcHor4Ay7MaMyR4+dW0/N38SQgq86XNz
 rp6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796183263; x=1796788063;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Nr688aQXfbvTEWwmvGafI86+w5aJqbbN4bIBAvrXM1A=;
 b=kGPZuOTS/PRtHXaOHCmWtzUef+Q0aqkPy12m9vuSxaO4gwSaZaj8kHabBye3f8GYkh
 Rv/0tQmNvUBZNDpHttK33qyCWzJ92DUSHomiT6wr9QVLc8+s5BsRo5cqm4/LlAqp+d3A
 vYugzCr4WujI/VLtTUSSa7O1Arvlw2rEVvWuPBG7P7CDwdmeEvsAXZOn8ws8WI93tdnd
 LZS1z83QrRnrHBJPp2PdnU3UMOfVyF3BHT+g96proMr857keoBUIYmNqE/UgXj+ceFDV
 RJGtBe05yOFb+5U5Gw7SQmw4NleBD/ml26Vhxu5bKKxn3B2RDIumTahZOUsNBKitLdkD
 FoEA==
X-Gm-Message-State: APuU4Z9c3+j3HSkwwsFFcF/mnVA5zrIVgpXS6vWDPItYEJ3Xj4uxaNO9
 r0e2PmyJxMVylaLW/s2+wCxP9wuGD6m0saW0i03dqK05ieEPqlQwPNCqPcblOobNOiRW0rfWpyx
 X67fgQWDo32u8nze+SsCv9xmZB8VQPlu2Ov2w2LdEw82DV2D+AsCMu18VIaSNAWmaByT/qKSROd
 BIyduBTQ==
X-Gm-Gg: AZFdTZfC2PWwdPagP2EcvMcTAwEOTDrQeIFC46wNu1extGsQ92ZqfCPFMlQKnHEaDA4
 xJdeKlqL3ZSqZypj7y14SdLZxYBtuECu8f8YSJepXKY+b79wq5MGdkjlG9vpfLrxHxqVswIn0fj
 uPTpy3ojRSmfwxXCHtorOAwX2p+jBSwT3+fUYnzifkdwzxYScKgSO2cMi2fIcl83W5GxQ96sPKM
 FICUEW8Qy5LuuMq43uF4JTI+wb11kLq4R877bSKVErO7eVH+mdgxzkvqRra9RVFdmnakR1D7RHY
 As1OPnQjoe3do1s77LerRIG0+BsPCZV87s/Py2c4ioInf5wG2AQWH7cHdLmKniqKBVSkitSIbaQ
 UlxNZaQB/do8ndn9jcV9K44ngBT4c1i7q9w7vCWI1wwSeET6w8fBtPEh6RA8uAhMl9/DpGVJxhO
 3U8evy9pHhmU0enuUjRF4DCim9yRglXf67uDQYdFkBg3qmzDP51VC9Ji3pTwQFQVihCbcw4HOXv
 rKPiW/ApAFl8/IuMDNHjG1asoyALO/I0xnPs+sFoQfGyfp+btq9QSwpPcwYlTwwHQ9ucEaew0z3
 Dxx4RoBzaUKzs35YpuPRG2wUUvQAtosXw7XYcVgRw/NWrqJwUR2OamyY0n8xLPHIcTPvchTvgAH
 Mxl3tkYXtWP/VYmpbLW1KolflZIAIUyU7IMBNJ4P7Rvig5WFIS0dz/j1nfPvTD3kK+V3T+L1mT6
 L99Ylbbqk5oIg14A==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a with SMTP id
 5b1f17b1804b1-4bb88819940mr905870145e9.30.1796183263026; 
 Tue, 01 Dec 2026 19:47:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b8429sm1671539705e9.14.2026.12.01.19.47.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 19:47:42 -0800 (PST)
X-Google-Original-From: "Selva Nair (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 03:47:42 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a
X-Gerrit-Change-Number: 2388
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2388?usp=email>
X-Gerrit-Commit: d17d11684b790584a975e90c0b565b4103b9371b
References: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MTgzMjYwMDAwLkliZDMzZjIwMTA4ZDNjYThkZGMxN2YxNDU1MDJkMjFkMmY2ZTZkOTFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <039640dd3d62eede92916b2c80fe948ac6fe76d8-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYbJt-000000007Ru-37WU
Subject: [Openvpn-devel] [S] Change in openvpn[master]: pkcs11: Initialize
 pkcs11-helper early
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Selva Nair \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: selva.nair@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Selva Nair \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5000294549295790966=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5000294549295790966==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2tbLU3MGzyU="; charset=UTF-8

--2tbLU3MGzyU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2388?usp=3Demail

to review the following change=2E
=


Change subject: pkcs11: Initialize pkcs11-helper early
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

pkcs11: Initialize pkcs11-helpe=
r early

Initializing before open_management() is required for
management i=
nterface directives such as pkcs11-id-count to
not error out if used during=
 the first management-hold,
for example=2E

Github: fixes OpenVPN/openvpn#1=
166

Change-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a
Signed-off-by: Se=
lva Nair <selva=2Enair@gmail=2Ecom>
---
M src/openvpn/init=2Ec
M src/openvp=
n/init=2Eh
M src/openvpn/openvpn=2Ec
3 files changed, 23 insertions(+), 14 =
deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/88/2388/1

diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec=

index 49fcaf6=2E=2E0cfde98 100644
--- a/src/openvpn/init=2Ec
+++ b/src/ope=
nvpn/init=2Ec
@@ -747,20 +747,6 @@
 
     do_link_socket_addr_new(c);
 
-#i=
f defined(ENABLE_PKCS11)
-    if (c->first_time)
-    {
-        int i;
-  =
      pkcs11_initialize(true, c->options=2Epkcs11_pin_cache_period);
-     =
   for (i =3D 0; i < MAX_PARMS && c->options=2Epkcs11_providers[i] !=3D NUL=
L; i++)
-        {
-            pkcs11_addProvider(
-                c->opt=
ions=2Epkcs11_providers[i], c->options=2Epkcs11_protected_authentication[i]=
,
-                c->options=2Epkcs11_private_mode[i], c->options=2Epkcs11=
_cert_private[i]);
-        }
-    }
-#endif
-
 #if 0 /* test get_user_pass=
 with GET_USER_PASS_NEED_OK flag */
     {
         /*
@@ -786,6 +772,26 @@=

 }
 
 void
+init_pkcs11(struct context *c)
+{
+#if defined(ENABLE_PKCS11)
=
+    if (c->first_time)
+    {
+        if (!pkcs11_initialize(true, c->opt=
ions=2Epkcs11_pin_cache_period))
+        {
+            msg(M_FATAL, "ERRO=
R: pkcs11-helper initialization failed=2E");
+        }
+        for (int i=
 =3D 0; i < MAX_PARMS && c->options=2Epkcs11_providers[i] !=3D NULL; i++)
+=
        {
+            pkcs11_addProvider(
+                c->options=2Epk=
cs11_providers[i], c->options=2Epkcs11_protected_authentication[i],
+      =
          c->options=2Epkcs11_private_mode[i], c->options=2Epkcs11_cert_pri=
vate[i]);
+        }
+    }
+#endif
+}
+
+void
 context_gc_free(struct cont=
ext *c)
 {
     gc_free(&c->c2=2Egc);
diff --git a/src/openvpn/init=2Eh b/s=
rc/openvpn/init=2Eh
index d028280=2E=2E131789bc 100644
--- a/src/openvpn/in=
it=2Eh
+++ b/src/openvpn/init=2Eh
@@ -34,6 +34,7 @@
 void context_clear_2(s=
truct context *c);
 
 void context_init_1(struct context *c);
+void init_pk=
cs11(struct context *c);
 
 void context_clear_all_except_first_time(struct=
 context *c);
 
diff --git a/src/openvpn/openvpn=2Ec b/src/openvpn/openvpn=
=2Ec
index d9a7c85=2E=2E50be82c 100644
--- a/src/openvpn/openvpn=2Ec
+++ b/=
src/openvpn/openvpn=2Ec
@@ -280,6 +280,8 @@
                 write_pid_file=
(c=2Eoptions=2Ewritepid, c=2Eoptions=2Echroot_dir);
             }
 
+     =
       init_pkcs11(&c);
+
 #ifdef ENABLE_MANAGEMENT
             /* open ma=
nagement subsystem */
             if (!open_management(&c))

-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: open=
vpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibd33f20108d3ca8ddc17f145502d21=
d2f6e6d91a
Gerrit-Change-Number: 2388
Gerrit-PatchSet: 1
Gerrit-Owner: Selv=
a Nair <selva=2Enair@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--2tbLU3MGzyU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Selva Nair would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">pkcs11: Initialize pkcs11-helper early<br><br>Initializing before=
 open_management() is required for<br>management interface directives such =
as pkcs11-id-count to<br>not error out if used during the first management-=
hold,<br>for example=2E<br><br>Github: fixes OpenVPN/openvpn#1166<br><br>Ch=
ange-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a<br>Signed-off-by: Selva =
Nair &lt;selva=2Enair@gmail=2Ecom&gt;<br>---<br>M src/openvpn/init=2Ec<br>M=
 src/openvpn/init=2Eh<br>M src/openvpn/openvpn=2Ec<br>3 files changed, 23 i=
nsertions(+), 14 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"f=
ont-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://ger=
rit=2Eopenvpn=2Enet:29418/openvpn refs/changes/88/2388/1</pre><pre style=3D=
"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git=
 a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf=
6=2E=2E0cfde98 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br>=
<span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -747,20 +747,6 @@</span=
><br><span> </span><br><span>     do_link_socket_addr_new(c);</span><br><sp=
an> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(ENABL=
E_PKCS11)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (c-&g=
t;first_time)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        int i;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        pkcs11_initialize(true,=
 c-&gt;options=2Epkcs11_pin_cache_period);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        for (i =3D 0; i &lt; MAX_PARMS &amp;&amp; c-&g=
t;options=2Epkcs11_providers[i] !=3D NULL; i++)</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            pkcs11_addProvider(</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                c-&gt;options=2Epkcs11_providers[i]=
, c-&gt;options=2Epkcs11_protected_authentication[i],</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                c-&gt;options=2Epkcs11_priv=
ate_mode[i], c-&gt;options=2Epkcs11_cert_private[i]);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br>=
<span> #if 0 /* test get_user_pass with GET_USER_PASS_NEED_OK flag */</span=
><br><span>     {</span><br><span>         /*</span><br><span>@@ -786,6 +77=
2,26 @@</span><br><span> }</span><br><span> </span><br><span> void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+init_pkcs11(struct context *=
c)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#if defined(ENABLE_PKCS11)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;first_time)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (!pkcs11_initialize(true,=
 c-&gt;options=2Epkcs11_pin_cache_period))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            msg(M_FATAL, &quot;ERROR: pkcs11-helper initializa=
tion failed=2E&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 for (int i =3D 0; i &lt; MAX_PARMS &amp;&amp; c-&gt;options=2Epkcs11_provi=
ders[i] !=3D NULL; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      pkcs11_addProvider(</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                c-&gt;options=2Epkcs11_providers[i], c-&gt;options=2E=
pkcs11_protected_authentication[i],</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                c-&gt;options=2Epkcs11_private_mode[i], c-&=
gt;options=2Epkcs11_cert_private[i]);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+void</span><br><span> context_gc_free(struct context *c)=
</span><br><span> {</span><br><span>     gc_free(&amp;c-&gt;c2=2Egc);</span=
><br><span>diff --git a/src/openvpn/init=2Eh b/src/openvpn/init=2Eh</span><=
br><span>index d028280=2E=2E131789bc 100644</span><br><span>--- a/src/openv=
pn/init=2Eh</span><br><span>+++ b/src/openvpn/init=2Eh</span><br><span>@@ -=
34,6 +34,7 @@</span><br><span> void context_clear_2(struct context *c);</sp=
an><br><span> </span><br><span> void context_init_1(struct context *c);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+void init_pkcs11(struct=
 context *c);</span><br><span> </span><br><span> void context_clear_all_exc=
ept_first_time(struct context *c);</span><br><span> </span><br><span>diff -=
-git a/src/openvpn/openvpn=2Ec b/src/openvpn/openvpn=2Ec</span><br><span>in=
dex d9a7c85=2E=2E50be82c 100644</span><br><span>--- a/src/openvpn/openvpn=
=2Ec</span><br><span>+++ b/src/openvpn/openvpn=2Ec</span><br><span>@@ -280,=
6 +280,8 @@</span><br><span>                 write_pid_file(c=2Eoptions=2Ew=
ritepid, c=2Eoptions=2Echroot_dir);</span><br><span>             }</span><b=
r><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  init_pkcs11(&amp;c);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span> #ifdef ENABLE_MANAGEMENT</span><br><span>             =
/* open management subsystem */</span><br><span>             if (!open_mana=
gement(&amp;c))</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail">change 2388</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ibd33f20108d3ca8dd=
c17f145502d21d2f6e6d91a </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2388 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Selva Nair &lt;selva=2Enair@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--2tbLU3MGzyU=--


--===============5000294549295790966==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5000294549295790966==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5000294549295790966==--

