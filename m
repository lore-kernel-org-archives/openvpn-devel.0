Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8F0606A31F
	for <openvpn-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Rw/b5Egf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QzG8uxLY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dSelcqjx;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ENrAsbHw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=4slyLccDeZDTGUIqBhQh63I/0QTS90lgrESD35rBNhc=; b=Rw/b5EgfPRZA2AxDSKAXl2j5SP
	iO8DsuedBkq9CyJ7PgYArLDAGARkVemTe+rmeA0G7e3PDCfkjBE+RDcjt/PK71o0YuA9YeJ7E8qdm
	R033ZV0bWd6nPJr+y4J33dMoVBjQf0I+GhkFg9NhKRzmKPpPWUyKb4SuR4VL5wTjG3ZE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjAQd-000000007gL-2qyb;
	Thu, 31 Dec 2026 07:18:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjAQZ-000000007gD-3H1D
 for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 07:18:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FHnaJgc8Ch3dnyRhn3O6WFj8mFNL7VHgQFlX2H0nw0E=; b=QzG8uxLYm1C4xvU4kgiWBhVaSD
 I7KyyBYl3hMQyCxRJweBUFY3Ees1z2xVS/1IiVTdpNoHwIXVaR3Z9i74x4rF2vBnPY1CU1pLkoRFZ
 L6Wpl8ew1AJN2GewTXLWN/Qo8FeR3Eoklqu3wV37D2A0OzYJw50eQ6di/TIxenavdK74=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FHnaJgc8Ch3dnyRhn3O6WFj8mFNL7VHgQFlX2H0nw0E=; b=dSelcqjxz8ju8bp+YE1nH3hcUe
 NA4F0b4ttYye1h112sZ4SbWUGllR7EKlbCHLj2v4cSRnQ+oDj/+wr/d//PZOV1D4X2dz6D3UCOQfr
 NTyA++Jem4aaxCbbfZEr1IJba/ovRePsu7FTlgePhT8SqHIV4hOhd/c3JB52CF4Sa7mU=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjAQX-000000002zl-3nUd for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 07:18:23 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bf3936422aso26941925e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 23:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798701495; x=1799306295; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FHnaJgc8Ch3dnyRhn3O6WFj8mFNL7VHgQFlX2H0nw0E=;
 b=ENrAsbHw91tXmG66atA9r8oOfpNEBFSFVDxsgd5WtbQ0uLteEAsaK4HM2OwJPAlEsr
 W/0qes66LkAc8lzDrQDx9TxVq1IIVpVGPSH6WPU3Tbr8hemIIsFes55pWNy2Ebdfy+Ai
 iNC7GMBl121pbbrfo8x+kuIXMLlFxxPLpxsfIr6M5kBOwMs64W/5mbWlpXRnVPzp5FH1
 UdMQYF92RdSgChOvQdgJyHR/mfdGDokD6bs8RFG3SB9hjws/FvEWCcZzU7kPkeeLkjOT
 mxHTF7yaLv2KgOzOFrMEvVhwEx/2+M/H769CJBYRQ65xojHoySoFreBjQ4GquuSP+A5n
 kcRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798701495; x=1799306295;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FHnaJgc8Ch3dnyRhn3O6WFj8mFNL7VHgQFlX2H0nw0E=;
 b=gPzpUyfwjroVNwymB9GaRC5exEILVYOjd6SW9eGw5/KFVRb4++BjXKcsG+0okH0eVE
 my2QhXDtGACclExdaqvpsK1OmaA7EbdjJBBw02SGe98jsibWaHJi0xTJ+mJrJqUqbOUS
 DxLJlDjfEfXOh4vsxrzN43ztknFwRQ1Lj8J+YluSVUI8HlIuZ7quEc5SN0J+TA8ZFpEU
 7lTjhmAJeNVODxhXt430PFCOO9DB/FurNyIbotzmAT4gH4Vh8lekY/UWu9cM3yVcSUaC
 TgqFdORJyCYZ7bGKupbaYZhTU3PsTDr5kB166pv/CkhpBYmhCpAT26+K1MIBClEWM+X2
 P5Rw==
X-Gm-Message-State: AB4q+uHbhJaC2odtVETITgpp61Ore1TgL9z5ZKusbxeIZyNu8/N5rP5O
 sHfdaFweTLqZsNVtW/bo8DZkO9BTsMB+PcrJrcsiBl1VYCbutKk6HBDZD8JH+6f76ji9jqXWO3m
 pfraKpTYCoWWp6a2AIEthr50pkCiPJN5igoEgHmelVT3BiX8waiRtCLxyuxpsDeNbICABXLU32O
 tQq4u02w==
X-Gm-Gg: AZFdTZfBKRM0OYck+ltEtRnYcDwHwUmajWZ5gIWvXp2XdP2zKA8bTqdHBgn9I4Wpkpz
 tpYdNYgqJEdh713uTbGpOJjYLREM1rem/sEaBule1AdWDIn63rHbiQUnPo+FJulIflkQ55MvsLL
 WrEIlTP5Bc5YqB0oAPV9oL8FseJvET63VW1RtK02HJlrkBBycK8axOvFij2LlYTlQ1scU6C7r9T
 vUydHtPwA6UAT57MTfKNwzBeZG5TWdUQCgxJLX8n7HaqScvEidoGfJ1Ovil15bagtJR1WFu+cb8
 zkNAhEyuu2cmSWfBDhhm5plwmaspC0hbKYcALhQQMbLsWjpgrThPaXToNDrXLD9ae4bH2C3l4Gm
 HHVWVIzeeso0BrXEqgZCISD+HDaKImqvUrGRIT+fbJ1f7HvYvYBGPPp0vjr1U+YTGELt1j1z6rp
 ZtebtLo8ItYt0nnht2a78EChu8O6O/xdfVlZdD0i1PMrNMfeA8+BlJFoTxHVh0TmxzMkIhUDO7Q
 djuhSk1LMMWa1wvQS/XkyzZa35Pqk+a8Ym3OJ4jTxgDJLis+7YvSeYBPb42esltepoxKZl8oe12
 /9Qpc/fJayRD1VsvEgP2Fq/+q5GQC8o++p2C8i1+05CacTjUJzLGMZviBRoAlF4p2FJSYG8q2VV
 eko7Qel9KhNSsVvp8NIrd8tnonYDj25C29PIJSy/SZiCAK2rfd3zn5N+lt+sDoTlCtIo640ZFM/
 JNLqqXP1Gv66/gTU+lHcUArLRRUZnFQz2qqzhBuBw=
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id
 5b1f17b1804b1-4bdcf8f8c55mr460184345e9.35.1798701494802; 
 Wed, 30 Dec 2026 23:18:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm993357725e9.13.2026.12.30.23.18.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 23:18:14 -0800 (PST)
X-Google-Original-From: "Jiaxuan Guo (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 31 Dec 2026 07:18:14 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4453d8cd4228e3e7e6bd34e072acf3504705e14a
X-Gerrit-Change-Number: 2518
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2518?usp=email>
X-Gerrit-Commit: 7b2f0573a35785aadf61c4dd36c0bf7c20f0d50d
References: <gerrit.1798701492000.I4453d8cd4228e3e7e6bd34e072acf3504705e14a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NzAxNDkyMDAwLkk0NDUzZDhjZDQyMjhlM2U3ZTZiZDM0ZTA3MmFjZjM1MDQ3MDVlMTRhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <feb0147567d0fcc31e5dbd954a77f38c69d10c4a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjAQX-000000002zl-3nUd
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: p2p: make the data
 channel key only after the handshake
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Jiaxuan Guo \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Jiaxuan Guo \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1891341813906362324=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1891341813906362324==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="kQYE2vymP00="; charset=UTF-8

--kQYE2vymP00=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2518?usp=3Demail

to review the following change=2E
=


Change subject: p2p: make the data channel key only after the handshake
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

p2p: make the=
 data channel key only after the handshake

When a peer reconnects in p2p m=
ode without --pull, the TLS server trusts
the new session at S_SENT_KEY, wh=
ile it still waits for the last ACK=2E
multi_state becomes CAS_RECONNECT_PE=
NDING, and wait_for_connect starts
with 1 second=2E This timer counts whole=
 seconds, so it can run out before
the ACK is there=2E check_connection_est=
ablished() then calls do_up(), which
makes the data channel key=2E session_=
move_active() never runs for this key,
and ks->established stays 0=2E

To s=
hould_trigger_renegotiation() such a key is as old as the epoch, so
tls_pro=
cess() starts a soft reset at once=2E The peer drops the first request
if i=
ts own key is still at S_ACTIVE, because the key IDs differ=2E It rejects
t=
he retransmissions as premature, because its auth_deferred_expire is not
ov=
er=2E The renegotiation fails after --hand-window, and the session with the=

good key moves to TM_LAME_DUCK=2E

With DCO the next session then cannot s=
end=2E Its new peer in the kernel has
no keys, but dco_keys_installed still=
 counts the old one, so the new key
goes to the secondary slot=2E tls_selec=
t_encryption_key() prefers the old key
until the new one's auth_deferred_ex=
pire is over, so the slots are not
swapped before that=2E

Let the timer go=
 on until the primary key is S_ACTIVE=2E If it runs out
before that, it che=
cks again at the next second=2E A first connection reaches
CAS_WAITING_OPTI=
ONS_IMPORT through session_move_active() and is not
affected, nor are --mod=
e server and --pull=2E

GitHub: closes OpenVPN/openvpn#1227
Change-Id: I445=
3d8cd4228e3e7e6bd34e072acf3504705e14a
Signed-off-by: Jiaxuan Guo <guojx1998=
@gmail=2Ecom>
---
M src/openvpn/forward=2Ec
1 file changed, 7 insertions(+)=
, 1 deletion(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn re=
fs/changes/18/2518/1

diff --git a/src/openvpn/forward=2Ec b/src/openvpn/fo=
rward=2Ec
index d375807=2E=2Ee7af74c7 100644
--- a/src/openvpn/forward=2Ec
=
+++ b/src/openvpn/forward=2Ec
@@ -348,7 +348,13 @@
 static void
 check_conn=
ection_established(struct context *c)
 {
-    if (connection_established(c)=
)
+    /* When a peer reconnects in p2p mode without --pull, the TLS server=
 gets
+     * here while it may still wait for the last ACK of the handshak=
e=2E A key
+     * made now would never get its 'established' time and woul=
d be
+     * renegotiated at once=2E Wait for S_ACTIVE=2E */
+    if (conne=
ction_established(c)
+        && (!c->c2=2Etls_multi || c->options=2Emode !=
=3D MODE_POINT_TO_POINT || c->options=2Epull
+            || get_primary_ke=
y(c->c2=2Etls_multi)->state >=3D S_ACTIVE))
     {
         /* if --pull wa=
s specified, send a push request to server */
         if (c->c2=2Etls_mult=
i && c->options=2Epull)

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2518?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I4453d8cd4228e3e7e6bd34e072acf3504705e14a
Gerrit-Change-Number: 2518=

Gerrit-PatchSet: 1
Gerrit-Owner: Jiaxuan Guo
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--kQYE2vymP00=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Jiaxuan Guo would like Arne S=
chwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2518?usp=3Demail">View Change</a></p><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">p2p: make the data channel key only after the handshake<br><br>W=
hen a peer reconnects in p2p mode without --pull, the TLS server trusts<br>=
the new session at S_SENT_KEY, while it still waits for the last ACK=2E<br>=
multi_state becomes CAS_RECONNECT_PENDING, and wait_for_connect starts<br>w=
ith 1 second=2E This timer counts whole seconds, so it can run out before<b=
r>the ACK is there=2E check_connection_established() then calls do_up(), wh=
ich<br>makes the data channel key=2E session_move_active() never runs for t=
his key,<br>and ks-&gt;established stays 0=2E<br><br>To should_trigger_rene=
gotiation() such a key is as old as the epoch, so<br>tls_process() starts a=
 soft reset at once=2E The peer drops the first request<br>if its own key i=
s still at S_ACTIVE, because the key IDs differ=2E It rejects<br>the retran=
smissions as premature, because its auth_deferred_expire is not<br>over=2E =
The renegotiation fails after --hand-window, and the session with the<br>go=
od key moves to TM_LAME_DUCK=2E<br><br>With DCO the next session then canno=
t send=2E Its new peer in the kernel has<br>no keys, but dco_keys_installed=
 still counts the old one, so the new key<br>goes to the secondary slot=2E =
tls_select_encryption_key() prefers the old key<br>until the new one&#39;s =
auth_deferred_expire is over, so the slots are not<br>swapped before that=
=2E<br><br>Let the timer go on until the primary key is S_ACTIVE=2E If it r=
uns out<br>before that, it checks again at the next second=2E A first conne=
ction reaches<br>CAS_WAITING_OPTIONS_IMPORT through session_move_active() a=
nd is not<br>affected, nor are --mode server and --pull=2E<br><br>GitHub: c=
loses OpenVPN/openvpn#1227<br>Change-Id: I4453d8cd4228e3e7e6bd34e072acf3504=
705e14a<br>Signed-off-by: Jiaxuan Guo &lt;guojx1998@gmail=2Ecom&gt;<br>---<=
br>M src/openvpn/forward=2Ec<br>1 file changed, 7 insertions(+), 1 deletion=
(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/=
openvpn refs/changes/18/2518/1</pre><pre style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/forward=2Ec=
 b/src/openvpn/forward=2Ec</span><br><span>index d375807=2E=2Ee7af74c7 1006=
44</span><br><span>--- a/src/openvpn/forward=2Ec</span><br><span>+++ b/src/=
openvpn/forward=2Ec</span><br><span>@@ -348,7 +348,13 @@</span><br><span> s=
tatic void</span><br><span> check_connection_established(struct context *c)=
</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  if (connection_established(c))</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    /* When a peer reconnects in p2p mode without --pull, the =
TLS server gets</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * here while it may still wait for the last ACK of the handshake=2E A key<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * made now woul=
d never get its &#39;established&#39; time and would be</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+     * renegotiated at once=2E Wait for=
 S_ACTIVE=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (connection_established(c)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        &amp;&amp; (!c-&gt;c2=2Etls_multi || c-&gt;options=2Emode=
 !=3D MODE_POINT_TO_POINT || c-&gt;options=2Epull</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            || get_primary_key(c-&gt;c2=2Etls=
_multi)-&gt;state &gt;=3D S_ACTIVE))</span><br><span>     {</span><br><span=
>         /* if --pull was specified, send a push request to server */</spa=
n><br><span>         if (c-&gt;c2=2Etls_multi &amp;&amp; c-&gt;options=2Epu=
ll)</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2518?usp=3Demail">change 2518</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2518?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: I4453d8cd4228e3e7e6bd34e072=
acf3504705e14a </div>
<div style=3D"display:none"> Gerrit-Change-Number: 25=
18 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Jiaxuan Guo </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@=
lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></h=
tml>
--kQYE2vymP00=--


--===============1891341813906362324==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1891341813906362324==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1891341813906362324==--

