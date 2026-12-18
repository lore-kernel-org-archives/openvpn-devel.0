Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26720606A683
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aKddvg4D;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Z5n5DI0F;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fwLX65IC;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=D1hHSQMB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7CoajU2dzosrOz0thxTar68Le9Xse5WXkG86V3JM0zo=; b=aKddvg4DSkTp5IFO05bAvbPKFk
	qS7MWLEKsgz0hwUBsoXCq/GTMjBeobE+MlRbmS3tx9I7K4lyjoTj/i+D5OuApHpfZArX02tmm5ulu
	R7hh6lpj+sacHhVAOD1JQV/plAipqaoDEzlYwnosnY8rlfxAbpcYa7o/lwX6qktA0Kkk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeYJg-000000005Xt-3b2L;
	Fri, 18 Dec 2026 13:48:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeYJe-000000005Xi-0ZOB
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:48:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9dMzPXvmXQu9s1oMf23gs/Tjfl1QcfkS/h7/G8jaZDQ=; b=Z5n5DI0Ffv2Dg6cjZsV7gTg0FM
 fIaLy44jz6IL9n5iKxSGB/UnssdURcKUGzSyFn2yRX6VMZTVQxWMg3oSm/bl8tDcSO/n7d0ziqlhr
 WUp9Z8X3dxQgq6BU89tpIcQlJI7no9nykow3LEOipWh/xd19W8a7O7g3fpMOkjkip53A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9dMzPXvmXQu9s1oMf23gs/Tjfl1QcfkS/h7/G8jaZDQ=; b=fwLX65IC1vzHlU7dfJ8YR9T8Wl
 V4/JnKqk59dzxNbYHwFtAv9fVYx2feC1NWyKHUbr5UmAjdcm/jPahUJrtV6bH1RjtL8UwCBRDS9ke
 bAngX3igaq3LshoBu4HLjVRcV0kgNCT84lWtuFFMngzwghfzC2WjxUMoommdHYjo8Ug8=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeYJY-000000007HM-36dZ for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:48:05 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ecbcb9b17fso978039f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 05:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797601678; x=1798206478; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9dMzPXvmXQu9s1oMf23gs/Tjfl1QcfkS/h7/G8jaZDQ=;
 b=D1hHSQMBTVS4QoI9CnRw+mIcCWg8gfsaVOEe5ixhptppfv/F4RA9ueg9Iz0MEzXk1J
 3MGO/fLTWczSl9T9TVKXC+qKGneKnyBl57lpmrYPNHzeP6pqhTp4w/MR3tb1bAZbBdOT
 XqPnGR9Y0Y6Pmi48EIBc4P4qKAgMr/MwQFCf+sMgAtUiWEMQZ8GLoJX+6UyvlCPK51ub
 1Em4iPESZ4HfG7VDpDm6dZM7sBgOnUduIyfd9kqDvmlwnKxlgg5ZJFnS9CyRc7+q1L2C
 xgmeqddgMMWVZuQcNuxalmL1o92p0u71bPzw5pKf3u50UiaD3rfpnuVNlwHbloI4Xum6
 YXyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601678; x=1798206478;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9dMzPXvmXQu9s1oMf23gs/Tjfl1QcfkS/h7/G8jaZDQ=;
 b=OH7GqkKNK4sP5RLecbrD9EkaMgFOFqQ4WcDcbVzrj55oV9GpqYEIGFACEzbZjA98m4
 n5uR07V8BbH776t/QamtSM30r0nj8X9sgzcuvR61upEwmzE+Z84gCEbvjjZTSthWRj/W
 3+3uVr6KARdeVZdzATTo60rAtUcUdH4o/yExZFGeP7PH5b2qrvT1/UnMWiMvzOHW5/nr
 2s2eFaB3BuuxWjU8zZxOoWW++nARJYavC3fAnD4uqDqXL76NM3HqNwdDnedUhXPhjncT
 G+1KkaQEba7lbS1YMZDCFW3ad7lUitdDKjPHNfTN0fTeLQ549UPIFp23v58h1RAcvGIu
 YBNg==
X-Forwarded-Encrypted: i=1;
 AL+hErEzW3ES6CoX9y6KS+Cip0Oli6hAsxYPflrh/AgwaI8gupwGWUqBJeZlwKWXIIFKlyoH6UJVIBMTcSSyKkwO@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF/ooKU3Qw6c+AnUTl21aXW4DtWQAi8mIa4doMYhj5RPLt9ndwy
 /9Q3lxFhs4csUxmaVCBDpa5P74ImxLrOjyMW5LLh96zgIXdLGv5/3VkSI/+5Ffv/Vw3FXNjp9Bf
 YIVvX59GbGDOsEgtzDb4D6wZ4NVhSD2fDAQUj+KASNrZhldvGGXe1/FCPQZ6oJW/aeh6b
X-Gm-Gg: AZFdTZdRmcjnSvh3kD/hgp+HSmqKMhBtQdhTCya/ldJnKOROKcQw6GZfkBbpUlD3z4N
 3cGTqRcAX7QakNMfvjlJgE8v8wzdgHSaAaHc2ezrmRTnw7lTXE5KpKFgGU+wbalpz5Bp2avRObl
 DWuwSZDFFNbTCR76x8xrI8eEaD7YCRgD+fHC1xomhd0keeq5N1xLyMqjH1B8UTEuFoxN/l312UP
 qZbEiYfMHlaI2ZxUcQmyn7IXt7Y+s1o/nbvwTq5FpQJ893F8ScQJvfkxOuvdJwbqHgfDSx9XAq1
 cUJlgTJ4rGnBgc2N32QO5dwyI6ja+X6lKwbhoFrTOble488ghyd4YRAQnvrQHwqGzd4MZRa9hZK
 +te2ACnKEjBTaN3uPycK1/lwlZsO20O1gVm2FEtem6GHEQr3hoK9iz+Mq1BBKk+ZnaEpiBlGxVA
 AQ3qhkoLmizZygIZ69cXF+fnPFSFD9TjIlh/n2xofBEPXtWhnNoWp5B5qAxgFfb5kQwLzmWhzFH
 bfL27lix+6Pmz+xLWrVx0sH478IzfCffzwUEmAxVKLpuoWCUEeIG9pHTTl3kghot3f0W6U4WTay
 iuUIl2vg8+LYDYrg+UD9Ox1y+ascKRdKCJC/3wMkYJuGJK5emPvqt2lcNr/Ojcbl6Vson3yqcnT
 vWTL5SwydaiVb60UM5FGELIoTIoKVBvq/wNPdxSz6hQPjemAv/sqjkJu4ZQlX+z7AeQWYedjV+W
 dHpBnO+KsfuQd5XwtXiU6r2ZkiC5ELyjv2Hpe7lg==
X-Received: by 2002:a05:6000:18a6:b0:49f:800e:aefc with SMTP id
 ffacd0b85a97d-4ed709e957dmr3778670f8f.14.1797601677914; 
 Fri, 18 Dec 2026 05:47:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ed325d63a4sm5580395f8f.29.2026.12.18.05.47.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:47:57 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 13:47:57 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
X-Gerrit-Change-Number: 2437
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2437?usp=email>
X-Gerrit-Commit: 3d79e3966da57f396b0196213c6353e6524157d1
In-Reply-To: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
References: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYyMDQ4MDAwLkkwZDcyMmYzNjczZTAxNzY0NWU2ZGI4ODdkODI5Yjg5NzZjYjdmNTlmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <95d47c3aa825951e1318037c98905ee445d67b36-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeYJY-000000007HM-36dZ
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>, Max Fillinger <max@max-fillinger.net>
Content-Type: multipart/mixed; boundary="===============8350170186046880084=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8350170186046880084==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rpyn1yB4Lig="; charset=UTF-8

--rpyn1yB4Lig=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2437?usp=3Demail )

Change subject: forward: don't read the opc=
ode of a dropped packet
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

forward: don't read the opcode of a dropped packet

When link_so=
cket_bad_incoming_addr() rejects a packet, it sets the
buffer length to 0, =
but process_incoming_link_part1() still read the
opcode from the stale firs=
t byte=2E With DCO, a packet from an unknown
address starting with a P_DATA=
_V1 opcode logged that the server must
be upgraded=2E This only happens dur=
ing the TLS handshake: once the peer
is handed to the kernel, it drops such=
 packets itself=2E

Only read the opcode while the buffer holds data=2E

Ch=
ange-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
Signed-off-by: Razvan Co=
jocaru <razvanc@mailbox=2Eorg>
Acked-by: Max Fillinger <max@max-fillinger=
=2Enet>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437
Message=
-Id: <20261217070412=2E31211-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2E=
mail-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42751=2Ehtml
=
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/for=
ward=2Ec
1 file changed, 2 insertions(+), 3 deletions(-)




diff --git a/s=
rc/openvpn/forward=2Ec b/src/openvpn/forward=2Ec
index fb2402b=2E=2Ee952663=
 100644
--- a/src/openvpn/forward=2Ec
+++ b/src/openvpn/forward=2Ec
@@ -107=
2,8 +1072,6 @@
 
         if (c->c2=2Etls_multi)
         {
-            ui=
nt8_t opcode =3D *BPTR(&c->c2=2Ebuf) >> P_OPCODE_SHIFT;
-
             /*
 =
             * If DCO is enabled, the kernel drivers require that the
     =
         * other end only sends P_DATA_V2 packets=2E V1 are unknown
@@ -108=
2,7 +1080,8 @@
              *
              * This can only happen with pa=
rticular old (2=2E4=2E0-2=2E4=2E4) servers=2E
              */
-           =
 if ((opcode =3D=3D P_DATA_V1) && dco_enabled(&c->options))
+            if=
 (c->c2=2Ebuf=2Elen > 0 && (*BPTR(&c->c2=2Ebuf) >> P_OPCODE_SHIFT) =3D=3D P=
_DATA_V1
+                && dco_enabled(&c->options))
             {
     =
            msg(D_LINK_ERRORS, "Data Channel Offload doesn't support DATA_V=
1 packets=2E "
                                    "Upgrade your server to =
2=2E4=2E5 or newer=2E");

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2437?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change=
-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
Gerrit-Change-Number: 2437
G=
errit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-CC: openvpn-devel <openvp=
n-devel@lists=2Esourceforge=2Enet>

--rpyn1yB4Lig=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2437?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">forward: don&#39;t read the opcode=
 of a dropped packet<br><br>When link_socket_bad_incoming_addr() rejects a =
packet, it sets the<br>buffer length to 0, but process_incoming_link_part1(=
) still read the<br>opcode from the stale first byte=2E With DCO, a packet =
from an unknown<br>address starting with a P_DATA_V1 opcode logged that the=
 server must<br>be upgraded=2E This only happens during the TLS handshake: =
once the peer<br>is handed to the kernel, it drops such packets itself=2E<b=
r><br>Only read the opcode while the buffer holds data=2E<br><br>Change-Id:=
 I0d722f3673e017645e6db887d829b8976cb7f59f<br>Signed-off-by: Razvan Cojocar=
u &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Max Fillinger &lt;max@max-fill=
inger=2Enet&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
437<br>Message-Id: &lt;20261217070412=2E31211-1-gert@greenie=2Emuc=2Ede&gt;=
<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=
=2Enet/msg42751=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emu=
c=2Ede&gt;<br>---<br>M src/openvpn/forward=2Ec<br>1 file changed, 2 inserti=
ons(+), 3 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/forward=2E=
c b/src/openvpn/forward=2Ec</span><br><span>index fb2402b=2E=2Ee952663 1006=
44</span><br><span>--- a/src/openvpn/forward=2Ec</span><br><span>+++ b/src/=
openvpn/forward=2Ec</span><br><span>@@ -1072,8 +1072,6 @@</span><br><span> =
</span><br><span>         if (c-&gt;c2=2Etls_multi)</span><br><span>       =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            uint8_=
t opcode =3D *BPTR(&amp;c-&gt;c2=2Ebuf) &gt;&gt; P_OPCODE_SHIFT;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>             /*=
</span><br><span>              * If DCO is enabled, the kernel drivers requ=
ire that the</span><br><span>              * other end only sends P_DATA_V2=
 packets=2E V1 are unknown</span><br><span>@@ -1082,7 +1080,8 @@</span><br>=
<span>              *</span><br><span>              * This can only happen =
with particular old (2=2E4=2E0-2=2E4=2E4) servers=2E</span><br><span>      =
        */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 if ((opcode =3D=3D P_DATA_V1) &amp;&amp; dco_enabled(&amp;c-&gt;options))<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (c-&g=
t;c2=2Ebuf=2Elen &gt; 0 &amp;&amp; (*BPTR(&amp;c-&gt;c2=2Ebuf) &gt;&gt; P_O=
PCODE_SHIFT) =3D=3D P_DATA_V1</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                &amp;&amp; dco_enabled(&amp;c-&gt;options))</span=
><br><span>             {</span><br><span>                 msg(D_LINK_ERROR=
S, &quot;Data Channel Offload doesn&#39;t support DATA_V1 packets=2E &quot;=
</span><br><span>                                    &quot;Upgrade your ser=
ver to 2=2E4=2E5 or newer=2E&quot;);</span><br></pre><p>To view, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=3Demail">change =
2437</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I0d722f3673e017645e6db887d829b8976cb7f59f </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2437 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Max Fillinger &lt;max@max-filling=
er=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--rpyn1yB4Lig=--


--===============8350170186046880084==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8350170186046880084==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8350170186046880084==--

