Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E5B606A698
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Rny89KpA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kh0UnngY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QYsURBVD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NFYNGUVJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aILq1iRNDTqNgX1W5EGdcwy5gC5lGN34LawnOmcj5LU=; b=Rny89KpA8N1BTQqtYtno5sq8s5
	qQXDF8FBWN/GHhlzHxB7kZTuXwdDN3JirNg7LIWUtWQcLQcsxDLTn9j+hks7fHjLyl1yx7javfYfp
	w77Jt9/rRHKi/d7+lZawk7BzIky09KdL6JbUpRCRZ6vROGdX6xN5COzTGkhmPIGxmNy0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeYJe-000000006Wf-455P;
	Fri, 18 Dec 2026 13:48:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeYJe-000000006WW-0ZRE
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:48:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=x4kP/52vOn7oz6FbX69sfz9u+ucMXu0H662rk4ncHWM=; b=kh0UnngY18XTluHptbQpFBq969
 GXCTd86y3ta2ZoJtGHGMZPxl9wmVNsgAClT+t6Gku0uitsm1ZlemeuIlD+1mjWjJFX/ZZrR36iEcX
 oAlLqXPDeD6ZcSL1gcLKYBiGUbtaJ2bcBZX8gTTsf0yL6ogBqSBF4ftcW1SipzKvvOSY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=x4kP/52vOn7oz6FbX69sfz9u+ucMXu0H662rk4ncHWM=; b=QYsURBVDbhhls1pl2IKzDgvdFg
 yCX0I0gOnF5r3uWmFPxbRg8wENnTuveNgb6Bu67GvdMMa52EJgBm7AjGzgZcfcav0bNeOsPUwa7Zg
 dm85cxtXfJ+wA2utfWacxaqP+3qE+iY9widq+8BVjm9sjc+ZfB3A9cMHUG7UsQMBtV+s=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeYJX-000000005Fg-3upv for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:48:05 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso16899765e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 05:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797601677; x=1798206477; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=x4kP/52vOn7oz6FbX69sfz9u+ucMXu0H662rk4ncHWM=;
 b=NFYNGUVJBqHNU6W9Ve3VnVoe6k0o23QnfCRKUWpYPZRhuS1MtNZaZIRj70+GrUXTUK
 F7YFX7X0S/JwJuMailfSztjFJULjEBBhqOtLH7mijuQxRFIYlya2j5ugJyfKbS0QLeYK
 keIMryRTe6HL3iQW+YVSqIYAlHbyUkwg8AjtoK/yM+6AMkDbj0IrCnYeEGc6bQ4ohZkJ
 aKuOybqxmmgzU/vKMESDOOIu7NNhFz6M7P92uJjIOyjxDZZfjoM5q1ymzhcnHc8UN4OI
 kIgFGSzltJc/aUkxR4bbZmI2WvlKE8siX2dfvfZMoo+ZxoaejkNpM5qw0PvxpABFLrQM
 QVXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601677; x=1798206477;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=x4kP/52vOn7oz6FbX69sfz9u+ucMXu0H662rk4ncHWM=;
 b=O5hS/43qsQXQ5/b0ZaQ2qpFVip0+V0izTNQ8xsuQ+kbg0KdWGGgxj4XLWMeJQbHC9i
 t6GyS1LlBPzX/b0OVhLtD4AoBrKMRtGGVKVBxh8xpFFyL0mXc/T8a4zgqpWu33M2P9oI
 C2MTOSQyuC7rSenIOiVcgvA/zsuqUVxdSUK53p0w9CIaPnfUBzlgzHVa81TCF75v2PkX
 /f0Vibew5MwnZvDZXbKn1M2mC+WF3fyYwtnah6kjmamoKFGrDqfEfJ3czOCY2i52iYkL
 +eKn+Z6+WlqLfU2qIfk/xCEJ/lLv/CoSS9raNVb0Dh1yR6m4t7l3xc8F0RZJ7eX+2DbI
 ORRg==
X-Gm-Message-State: AB4q+uHLT62KCy2k07b9ljQwkM4X/GTRsHaiJSb7PoOucz6X5jYhJVM8
 zrmioF5or7cNCAKOKnPw5e62Xb1pQHK+ARH7sw95qmfjLCYaKhWSvHMuxo58HTowj2X4oXCPh4o
 OnWbyHyKH6pCt6i+rQUsQK5AAz4lriChiL6/R05pnFeJ/u9Ud3jEJk7mv1ztwzcIHd9Nv
X-Gm-Gg: AZFdTZcQA43zJV87vMJveSPsOfErU3eKPx4G5Hlr7FbeEfG6wtioU8tYobcqinU8ltW
 1H/r0gSNj+Dxn3UcoW6bHpkX0fvX3DvQ4IQfL06bt7cDk2XrmnPCUvYLdLWKQKla+cNEd+dF4wJ
 9HoFp/lRqDBTS/LkZToBe56MpY5Fcqr+CNgkJa0p3uLB4MwmwH1qm3gfvlpp6St4jiVo02/OXln
 W3Em3hI21jCwvFiQqXvZr1KRqwDELv0xP/sHM3uTo9+yYbkJgv5eEp8jyRK/Tv0d+ILJAaVOhg0
 qzKeinTqsCvetFOSPbHiI6rEij+o+7xtfaMHzJ587OTo5ZD1n9M5tMI829qjqGsW42Du+RGA29U
 5wKipSknIq6zAPvu0T0ZZcbcG/PkJR7qJMD6j3LdHYikRuzOnv2IBHSLdSIcCCsakTXJVWBCSQY
 490WKcykr6LFVYcJA6oB3Wnq6Atk81/5d4URyXDnmGYtLym/WbYJU0YvY7csb7jlgx1T8rh+97p
 2dd2paXCLxeXN4aGYaj3dJgmVnowPu3g8+8/x0o6jLHHBaZFJnuP0u2lx8jSrZ4PkJgthbhI2mT
 TYXIpFEHH6gHOpKalRaUOGSTN3SjKOpNkfQ3PMfgvqeQSkd3MdiR5jLoi2vHB5jxwUVCo4LRfw/
 YnKVgRhe1xH3hqqT4wheZbOsUCZhPlpZyQLGDFduFw8BbzK38DrFyLC/nw76xZDpx4h/nRr7LKc
 5IafYO1VMr5z3aQKnNZtvHF5JgQUm1kREqVAsVxQ==
X-Received: by 2002:a05:600c:3f0d:b0:4bd:a312:2136 with SMTP id
 5b1f17b1804b1-4bda5ee3859mr35114255e9.4.1797601677209; 
 Fri, 18 Dec 2026 05:47:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897a1b24sm303795365e9.11.2026.12.18.05.47.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:47:56 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 13:47:56 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Max Fillinger <max@max-fillinger.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
X-Gerrit-Change-Number: 2437
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2437?usp=email>
X-Gerrit-Commit: 3d79e3966da57f396b0196213c6353e6524157d1
In-Reply-To: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
References: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYyMDQ4MDAwLkkwZDcyMmYzNjczZTAxNzY0NWU2ZGI4ODdkODI5Yjg5NzZjYjdmNTlmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <95d47c3aa825951e1318037c98905ee445d67b36-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeYJX-000000005Fg-3upv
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1655584185125433418=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1655584185125433418==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="bSMRUziJ6nQ="; charset=UTF-8

--bSMRUziJ6nQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2437?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Max Fillinger


Change subject: forward: don't read the =
opcode of a dropped packet
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

forward: don't read the opcode of a dropped packet

When link=
_socket_bad_incoming_addr() rejects a packet, it sets the
buffer length to =
0, but process_incoming_link_part1() still read the
opcode from the stale f=
irst byte=2E With DCO, a packet from an unknown
address starting with a P_D=
ATA_V1 opcode logged that the server must
be upgraded=2E This only happens =
during the TLS handshake: once the peer
is handed to the kernel, it drops s=
uch packets itself=2E

Only read the opcode while the buffer holds data=2E
=

Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
Signed-off-by: Razvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Max Fillinger <max@max-fillinge=
r=2Enet>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437
Messag=
e-Id: <20261217070412=2E31211-1-gert@greenie=2Emuc=2Ede>
URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42751=2Eht=
ml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/=
forward=2Ec
1 file changed, 2 insertions(+), 3 deletions(-)


  git pull ss=
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/37/2437/3

diff --git=
 a/src/openvpn/forward=2Ec b/src/openvpn/forward=2Ec
index fb2402b=2E=2Ee95=
2663 100644
--- a/src/openvpn/forward=2Ec
+++ b/src/openvpn/forward=2Ec
@@ =
-1072,8 +1072,6 @@
 
         if (c->c2=2Etls_multi)
         {
-          =
  uint8_t opcode =3D *BPTR(&c->c2=2Ebuf) >> P_OPCODE_SHIFT;
-
             =
/*
              * If DCO is enabled, the kernel drivers require that the
 =
             * other end only sends P_DATA_V2 packets=2E V1 are unknown
@@ =
-1082,7 +1080,8 @@
              *
              * This can only happen wit=
h particular old (2=2E4=2E0-2=2E4=2E4) servers=2E
              */
-       =
     if ((opcode =3D=3D P_DATA_V1) && dco_enabled(&c->options))
+          =
  if (c->c2=2Ebuf=2Elen > 0 && (*BPTR(&c->c2=2Ebuf) >> P_OPCODE_SHIFT) =3D=
=3D P_DATA_V1
+                && dco_enabled(&c->options))
             {
=
                 msg(D_LINK_ERRORS, "Data Channel Offload doesn't support D=
ATA_V1 packets=2E "
                                    "Upgrade your serve=
r to 2=2E4=2E5 or newer=2E");

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2437?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
Gerrit-Change-Num=
ber: 2437
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Reviewer: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>

--bSMRUziJ6nQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2437?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Max Fillinger</p><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">fo=
rward: don&#39;t read the opcode of a dropped packet<br><br>When link_socke=
t_bad_incoming_addr() rejects a packet, it sets the<br>buffer length to 0, =
but process_incoming_link_part1() still read the<br>opcode from the stale f=
irst byte=2E With DCO, a packet from an unknown<br>address starting with a =
P_DATA_V1 opcode logged that the server must<br>be upgraded=2E This only ha=
ppens during the TLS handshake: once the peer<br>is handed to the kernel, i=
t drops such packets itself=2E<br><br>Only read the opcode while the buffer=
 holds data=2E<br><br>Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f<=
br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by=
: Max Fillinger &lt;max@max-fillinger=2Enet&gt;<br>Gerrit URL: https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2437<br>Message-Id: &lt;20261217070412=2E312=
11-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/o=
penvpn-devel@lists=2Esourceforge=2Enet/msg42751=2Ehtml<br>Signed-off-by: Ge=
rt Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/forward=
=2Ec<br>1 file changed, 2 insertions(+), 3 deletions(-)<br><br></pre><pre c=
lass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/37=
/2437/3</pre><pre style=3D"font-family: monospace,monospace; white-space: p=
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
ne"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I0d722f3673e0176=
45e6db887d829b8976cb7f59f </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2437 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>=

<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div=
>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@l=
ists=2Esourceforge=2Enet&gt; </div>

</body></html>
--bSMRUziJ6nQ=--


--===============1655584185125433418==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1655584185125433418==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1655584185125433418==--

