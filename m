Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59CA606A327
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WNXfS/Kv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jVEYgdY/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XhdB8ZYn;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UM581MS1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=yUOYNqyvknpxbIqqFvEpOxUu1wZeGZapkWudi4LiCoQ=; b=WNXfS/Kvh84/75LcoGrsb+lAGO
	UD3fsghwKUWX7kuUpQnBIx/pKOFOMhZ/5axRsWQvu9+xs+ccIFFuNa/VnuadOJfw4g1zoF4yF/OFE
	UWLBXS+NTOyfcv99BLXmo/Ps5w5uyqvuBCEqjV8X+Z7unEGvY7cDxFhNZY6LYw9qlJ1c=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdXyd-0000000028K-10gN;
	Tue, 15 Dec 2026 19:14:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdXyc-0000000028D-2MbX
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 19:14:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uRgmvtrxv8x5Ej0K4T8ZVmMgzmRfBYuu2Vy2mcivy4w=; b=jVEYgdY/7dyA3lrtHvhG2wrcNp
 jK9Y5tXlnpGW5pek8CEyKWhHUtHeZxlj7oZGcoyV807cSYOlus80qEW1tqpUNOl7O38PVWqcxaU2w
 njVCl12IB+hheO1FVH6oqBnu4AZKEnE+Ar3zoP4EZtxK32m/eYPTbYLypN4uOj03KZ0Q=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uRgmvtrxv8x5Ej0K4T8ZVmMgzmRfBYuu2Vy2mcivy4w=; b=XhdB8ZYnLliB+jec/QXotg3gkK
 jZhUVjhcRI4Gc83IVFYF9heVEGDMsJ0mBxBXQjgdvIVQoTfrLpQZLH3Cpjq2E7WInueKMkJ9Od+VP
 aCTq/9xEstTxh1LlG1yySSSA0Q8LWa572+JmHPtA8G2U+E53W0seCdEkHqRiLVmuQfyI=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdXyb-000000001Bs-2KA6 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 19:14:18 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so891663f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 11:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797362051; x=1797966851; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uRgmvtrxv8x5Ej0K4T8ZVmMgzmRfBYuu2Vy2mcivy4w=;
 b=UM581MS14x78PlXq4tr3ddGUNERWgp4cCO2V7vxMg0s5qzjwmv+8IMf5d7DIiAxPfe
 seiBLPyoFMTPkYEbGyv5ZBnKCdeAOj3V34EUC9StqLpb5xpAlaBpvg23qAzzTUB7bV4U
 MFy21VpGeZL5xEJe/8VdGLo1n6fG99uarUBNnzsoh0dYmtffe7G7QDCPdANuWTwUEWqH
 A+q1Ohgrt7VfapBY8OupwW3yilc+vAv1k1gzFsH7bIzQdlHUI6p7eXZy67ixfj8mTb+p
 mI3XbrHSQ6eeZ/Oa2tMIbDTU/KTjyJLpQ+MAnJR3Syf+a/43m8geMWm7/ML0OCO6tG7q
 rF+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797362051; x=1797966851;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uRgmvtrxv8x5Ej0K4T8ZVmMgzmRfBYuu2Vy2mcivy4w=;
 b=dc4tBvhkvqjlMVra25S5pxZUMzb3N3atV2f1t705EyFqSc4kLAvUhTQXi7pfe6/N4m
 VgF8U36Fd0RJCEe819qYErPESq+v9gc2fdGZbNW8UR7EGehspJedKPybalx0Hk9+dxmx
 Gwnr5sSW02FPMQEAidbMxiBVTEEb/MWjrWzZJqrht9QaVcU2Z5NCwrb24k0gbTuLCm0M
 focr4qEs6cQIMgA+8cj4QlovEtX14ODluRNHnhpOxBMjvp3sKHBlcVAsIZsLg9sv/feb
 24hA94SC2NTR0AUYCd5y1aVRgILVgo5OMKGku0jJJAKELzUjtyYcLidFIk8OuNzN6480
 oYww==
X-Gm-Message-State: AB4q+uFoiiQgQoaUyNMYWNhi8bcgkWgdTFCBCXEXzqboabsgSYXdnrJY
 uSStZ7Uxzj455aVZAGQNCmwdjoT/arJP80NRB7Hz1EAce6kzpYV5bWnoJRCK6pYRBo8XfD9usU7
 6Zs82AprIHamlUHzU+N2yHO9CzKwBvbB3un1IxJ7ANkq+nr2sKoyV9heqISQg8x+4CC5l4/xBs3
 OfpWMC/g==
X-Gm-Gg: AZFdTZfmjoLUppN1rhaP6okIwGK2yiCC4tC0X9d1msmaPptH3C2Sm3sM/6yL8TywOcD
 qjFMh1xRwrN/mld+duY0abWg3fYVYAXvtAGp8DvhvfwML3Wb9kBkl5szWMcgHtr0cnWX5xOX4+/
 EP58Yzy+JBvdLa5h0YlavNylRn1SZ9A/E54u9XOpq9H+n+L9TWOqh5b2Lfs1znPZW37AGFlzwqh
 m22aCJMKqnmMwDkxg9adAAigYwd7vPvxWB9+g2Qlyr1S0wH5gtvT+gxlBmNE+S5+sSMEnH4k/dD
 2dbJMlpy86+9BTRiM/WaasQcOeVdIMQ5u+v8t1bkuUFdZg7b3kl5qfAKsSwzKaYtOjMCI8Beeno
 FluAIMaKh+87etJNvA2lGMk5oyqUxWeW4KVN5UrbLMu2GHQy6uh3buQbjaWJ5/u2PRI2zI2LH0H
 beo64hoPUxPWeOtoAkpSJ1SFffg1ZKvH5gu0WSA4bt2pCN28DFuvXJWQ8fms+YPyy+XCajPqEhl
 h93zoQUocz+ilMqbQXckSGVi7P1vgsEMlmZczVhwv36ETL5yikjqy7Nj3ds3zNXDrdfoUrRVNXE
 yAkAfg81Ikj99yhAUu7PfhbffUtqo/UXuOPDKD6Ck7AhTgtnuhFvNcNL5uhVf/H5Nl4aDH1It5h
 TvhnEOoT0o3Yo/ZCRoX1OJJNUWjz6DnJFtOpFS9OME+ktgHMbzuxvU2stlqYxP+8w1Nde9x2DUU
 G1pml1lqwIXLqqXhzc6xYKv1vHTp//U6ArixVWpQ==
X-Received: by 2002:a05:6000:2409:b0:4e3:1bc2:8021 with SMTP id
 ffacd0b85a97d-4ea5bc7346cmr491480f8f.18.1797362050737; 
 Tue, 15 Dec 2026 11:14:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5ccbf3b0sm339923f8f.58.2026.12.15.11.14.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:14:10 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 19:14:10 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
X-Gerrit-Change-Number: 2437
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2437?usp=email>
X-Gerrit-Commit: 17a5dd182ec9631bd5c95d829c00dfcaf521efb1
References: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYyMDQ4MDAwLkkwZDcyMmYzNjczZTAxNzY0NWU2ZGI4ODdkODI5Yjg5NzZjYjdmNTlmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <519420afacfffa8a2e9ece385df5822c1c363adb-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdXyb-000000001Bs-2KA6
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: forward: don't read
 the opcode of a dropped packet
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
Content-Type: multipart/mixed; boundary="===============3666187000352651014=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3666187000352651014==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="oin7DMlH8mQ="; charset=UTF-8

--oin7DMlH8mQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2437?usp=3Demail

to review the following change=2E
=


Change subject: forward: don't read the opcode of a dropped packet
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

forward: don't read=
 the opcode of a dropped packet

When link_socket_bad_incoming_addr() rejec=
ts a packet, it sets the
buffer length to 0, but process_incoming_link_part=
1() still read the
opcode from the stale first byte=2E With DCO, a packet f=
rom an unknown
address starting with a P_DATA_V1 opcode logged that the ser=
ver must
be upgraded=2E

Only read the opcode while the buffer holds data=
=2E

Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
Signed-off-by: Ra=
zvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src/openvpn/forward=2Ec
1 file =
changed, 2 insertions(+), 3 deletions(-)



  git pull ssh://gerrit=2Eopenv=
pn=2Enet:29418/openvpn refs/changes/37/2437/1

diff --git a/src/openvpn/for=
ward=2Ec b/src/openvpn/forward=2Ec
index fb2402b=2E=2Ee952663 100644
--- a/=
src/openvpn/forward=2Ec
+++ b/src/openvpn/forward=2Ec
@@ -1072,8 +1072,6 @@=

 
         if (c->c2=2Etls_multi)
         {
-            uint8_t opcode =
=3D *BPTR(&c->c2=2Ebuf) >> P_OPCODE_SHIFT;
-
             /*
              =
* If DCO is enabled, the kernel drivers require that the
              * ot=
her end only sends P_DATA_V2 packets=2E V1 are unknown
@@ -1082,7 +1080,8 @=
@
              *
              * This can only happen with particular old =
(2=2E4=2E0-2=2E4=2E4) servers=2E
              */
-            if ((opcode =
=3D=3D P_DATA_V1) && dco_enabled(&c->options))
+            if (c->c2=2Ebuf=
=2Elen > 0 && (*BPTR(&c->c2=2Ebuf) >> P_OPCODE_SHIFT) =3D=3D P_DATA_V1
+   =
             && dco_enabled(&c->options))
             {
                 m=
sg(D_LINK_ERRORS, "Data Channel Offload doesn't support DATA_V1 packets=2E =
"
                                    "Upgrade your server to 2=2E4=2E5 or =
newer=2E");

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2437?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newc=
hange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0d72=
2f3673e017645e6db887d829b8976cb7f59f
Gerrit-Change-Number: 2437
Gerrit-Patc=
hSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-R=
eviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel=
 <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>

--oin7DMlH8mQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">forward: don&#39;t read the opcode of a dropped packet<=
br><br>When link_socket_bad_incoming_addr() rejects a packet, it sets the<b=
r>buffer length to 0, but process_incoming_link_part1() still read the<br>o=
pcode from the stale first byte=2E With DCO, a packet from an unknown<br>ad=
dress starting with a P_DATA_V1 opcode logged that the server must<br>be up=
graded=2E<br><br>Only read the opcode while the buffer holds data=2E<br><br=
>Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f<br>Signed-off-by: Raz=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/forward=
=2Ec<br>1 file changed, 2 insertions(+), 3 deletions(-)<br><br></pre><pre c=
lass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/37=
/2437/1</pre><pre style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;"><span>diff --git a/src/openvpn/forward=2Ec b/src/openvpn/forward=
=2Ec</span><br><span>index fb2402b=2E=2Ee952663 100644</span><br><span>--- =
a/src/openvpn/forward=2Ec</span><br><span>+++ b/src/openvpn/forward=2Ec</sp=
an><br><span>@@ -1072,8 +1072,6 @@</span><br><span> </span><br><span>      =
   if (c-&gt;c2=2Etls_multi)</span><br><span>         {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            uint8_t opcode =3D *BPTR(&amp=
;c-&gt;c2=2Ebuf) &gt;&gt; P_OPCODE_SHIFT;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-</span><br><span>             /*</span><br><span>      =
        * If DCO is enabled, the kernel drivers require that the</span><br>=
<span>              * other end only sends P_DATA_V2 packets=2E V1 are unkn=
own</span><br><span>@@ -1082,7 +1080,8 @@</span><br><span>              *</=
span><br><span>              * This can only happen with particular old (2=
=2E4=2E0-2=2E4=2E4) servers=2E</span><br><span>              */</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            if ((opcode =3D=3D P_=
DATA_V1) &amp;&amp; dco_enabled(&amp;c-&gt;options))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            if (c-&gt;c2=2Ebuf=2Elen &gt;=
 0 &amp;&amp; (*BPTR(&amp;c-&gt;c2=2Ebuf) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P=
_DATA_V1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
     &amp;&amp; dco_enabled(&amp;c-&gt;options))</span><br><span>          =
   {</span><br><span>                 msg(D_LINK_ERRORS, &quot;Data Channel=
 Offload doesn&#39;t support DATA_V1 packets=2E &quot;</span><br><span>    =
                                &quot;Upgrade your server to 2=2E4=2E5 or n=
ewer=2E&quot;);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=3Demail">change 2437</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: I0d722f3673e017645=
e6db887d829b8976cb7f59f </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2437 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<=
div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--oin7DMlH8mQ=--


--===============3666187000352651014==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3666187000352651014==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3666187000352651014==--

