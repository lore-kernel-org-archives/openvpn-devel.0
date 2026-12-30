Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95908606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 11:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ie0VghDo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hX+HBxBu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GfnNkb0n;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PQ3x5Buk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hI9p4qhDBmDONH1IvIHMNKmyBQ2OAJ1symF83P/yN0k=; b=ie0VghDo5a+oBfoGq6T/vdN5BU
	tvHuPrZCDDEHURhzHesreC6ZweHTu7EchwwCJbGZiH+QcSIDU0PnMiHGYPYC1R0OD9h23ra27rYI+
	rJEWjQyRAMDb1+Ill33d4HuEKHrEa8nPeACfW/aBaX9Dpfm7GCe9NrjBBBnK2Dv9gJ30=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xirbp-0000000064h-32MP;
	Wed, 30 Dec 2026 11:12:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xirbo-0000000064a-0zCB
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 11:12:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h3xWdrsUp5ONEmapih/EJQmNLoMDCQCye4/bds8HKXE=; b=hX+HBxBuv4Sjza5HUK8uNQJ0O1
 +aNBHe48uy3vH2Vqn6rfemCP5BiclUHx8HctN/nE2BU3wuZxUbse+3NhqaU6DpeEqoyEDIJ178kgv
 rmJ0unqQdQj3jfU7IoRAWwBcyw8IA4dnz3E6b9TDlJ0hJotRiHc9uiQL2vzzIesWPOy0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h3xWdrsUp5ONEmapih/EJQmNLoMDCQCye4/bds8HKXE=; b=GfnNkb0nsl2mngHDlSawrfuq9v
 sxELwQ5v9Atg04r9pKc1A09bnGbDrEqjmY5zlv8UX9RRYemQYEGUOJ/zTm8sEvAHZGFyzQqrpYkc+
 UURBPSmsVuw8V/gUV5s1xqDtUZeD/ht7rQf2boebFBVHOeeOKBIqxRwZxQuIfrrWdvlc=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xirbl-000000006qz-2pZi for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 11:12:44 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so49187135e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 03:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798629155; x=1799233955; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=h3xWdrsUp5ONEmapih/EJQmNLoMDCQCye4/bds8HKXE=;
 b=PQ3x5BukdcoltBQwvsESo8nRR7nhaqzzls14sW/hwB8e3Q05fhbCvEnZjMMHi73yrc
 DFv+Y5kEfZktFM/3m0y8Syl2HHQ1C3big/IT1TWBC9FiclrjB5afkRHnnd6B5f0MNvvo
 +YNsrRUYnQTdHsllunlleiu5N06HJHv/YtMa7/nox07IagBbmBrpCgrwaU6AXx4xwfNk
 0Ruz7wX1xn5lQ/gbWjV4pm39B9BlqJSEuRo0R70GuyJ6zpiSYXHc8fjIb/Jln3u1ZgIy
 Jd7GPDtf/R+gtTjkP7g1KDEpTSZpOFR2D4GHb1q4oVXc+VbR8Y/NjRMTRA+CdgGeaGRH
 C1kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629155; x=1799233955;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=h3xWdrsUp5ONEmapih/EJQmNLoMDCQCye4/bds8HKXE=;
 b=2zy5vBCxQmb/MtuZw7i3M54pu+zbP4dw/lSjPedJKP0wrlmSLIPedlL37EKuydr7s5
 kRvPheNIBnM/jvSxX+4ujxgxaz/EiyxhFNh2yYk7PUwdtQ7GPXtYBT0F5ZRz1ziUbu+y
 YpRIPzwvFjBW1JWsxfskWOfRxWoDx7l1hdXItoWCTGtk6xFDrZkcDPfU7PzzCIsnJTtM
 ks90PFEXNfOSvmxmlXmqt/Byp7aTN6kZG3mL2taMF0mVXomI7Dfjw/aCMIvb2Whg73z6
 glAiSSxhm3ylwquis3CROsAwCVvG9ImDAm2+eQK+HOT5bAnmtOs04LFQUx/q8cNjWb+O
 iQ3A==
X-Forwarded-Encrypted: i=1;
 AL+hErHeMTvNisGws0uXTEoavpEkNPNQt06UG7IRO0a+IHI0QR0+MHxKGnpvRL2cu9ZO83ZP48CsCsA3aEzI/v6X@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEcbDNBMrzqUa13wo8ydxebKKygCbOhm3xJ55jIWMtSLGEyGvO8
 m3RFV7NS8VJbzrsReL3Y+du6/SiwJfw0XeONtXpLJEmIV9DMwe2PPa3UYy26LBkaPazAFmCmoEc
 ORLysTgbY5loYrtNCC296zoeh1Lx5EJIGxFJ8IkYCdke9pXnxodF9w+MqqjLEQfvGCh2H
X-Gm-Gg: AZFdTZcg6N9KEsmUhqogO24v1Asvm1t4HKZkvOtwS7RGgAeLXmtIprmi/TEiybl6rFQ
 D9jFhVlKDzi2kiZr+3fDHxbJ4odb8Jt9/ClsKJji3sZBQkbSNRc0lxiMydx4PAVFielD7mPijGv
 9jK9oQREm/FReFxWbaz3TY1HIXQ3ZRWMU2/kfY0A9QRl2PZ9oC1PwWNYPycBJGXbf+5G743tiKh
 8GecF2drK5PZzxpKsfd/LzrM319GSwXgDaQh8EO9pypo0jq12pgUq3wSoO4DI9tumXFOltxcc+j
 VjoxOWB+IgjQIfwLRLJuPUISKiNxrUoXMdO0IFkyhs0HHmcVId939tBoV/M+TYQbi70IxFkXP8U
 +spf7XA0yy7oWsmzAD3c5mAd5AIvVkUhXNU5zTUgjjdUvPp/8K9wceqjaKSwzcco5qJU5ZssOfD
 CdnsYXsa+L3X2pPXRVL+FnhjkRgRAMIirdp43JphwHcaI4X2tWlgQ9eSST+viRK8gXk/QXVDx/F
 U3Earm2K+eteHa4lkL7nzZo3gNnq8b1E3BzZRHs1QvsZFAzL1cldUw+6mr6Sdkmrg1iQpu7EqsQ
 yqJsGbtm5ERo3aUVuMqGrLkkF5fx8u4i48ZirM6/T8W3Ex4mahEIST0+R9+jXEle+0VNadZDsmO
 tMR0aIibwIyW7+sYcmXEwYi7rrg4VwSUAu2CMJmAxLZhGSQ/QMnQvB7SLDLTmeSDo5Avn0W0yD9
 wpzrnMx2Mw28BR2Lmg1mesw9L+yO8N13YILjESLw==
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bdcf8bfb23mr433405395e9.13.1798629154796; 
 Wed, 30 Dec 2026 03:12:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm63442430f8f.42.2026.12.30.03.12.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 03:12:34 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 11:12:33 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 34
X-Gerrit-Change-Id: I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac
X-Gerrit-Change-Number: 1750
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1750?usp=email>
X-Gerrit-Commit: b507a4d63f2f89983ab911af072947ab65bbcb85
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 11:12:33 +0000
In-Reply-To: <gerrit.1782719911000.I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac@gerrit.openvpn.net>
References: <gerrit.1782719911000.I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkxZjlkN2I1YTVlYzE5YmY3N2MwYzIxMjc5NWY1ODNjNWJhNGMwM2FjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <74e77706b90866d48a0690f34802337b35e3570f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xirbl-000000006qz-2pZi
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Wrap the
 probes with tls-auth/tls-crypt/tls-crypt-v2
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0214396651970777842=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0214396651970777842==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="pV+ckQYZEWs="; charset=UTF-8

--pV+ckQYZEWs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=3Demail )

Change subj=
ect: probe: Wrap the probes with tls-auth/tls-crypt/tls-crypt-v2
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 34: Code-Re=
view-1

(14 comments)

Patchset:

PS34: 
I think this one needs a bit of re=
work=2E Did stare-at-code, LLM review and light testing=2E Will do more tes=
ting on the next revision=2E


Commit Message:

https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/1750/comment/04246481_f8203250?usp=3Demail :
PS34, Line 24:=
 with a plain P_CONTROL_V2=2E As with the stateless handling of the initial=

You confused me here=2E "plain" reads as "not wrapped"=2E Maybe: "and repl=
ies with a P_CONTROL_V2, wrapped with the client key but without the WKc"=
=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment/57b2ad7b_c6d0=
6ffa?usp=3Demail :
PS34, Line 27: reply=2E
Please mention this in tls-optio=
ns=2Erst, as admins won't find that in the commit message=2E


File src/ope=
nvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/com=
ment/89cbda66_6b80b858?usp=3Demail :
PS34, Line 107:     int opcode;       =
               /* P_CONTROL_WKC_V2 with tls-crypt-v2 */
`opcode' seems redu=
ndant=2E You can derive it in probe_send() from tas->tls_wrap=2Etls_crypt_v=
2_wkc=2E Can we drop the field? Single point of truth=2E

(Also, we'll need=
 to move this out of probe_run, when we make tas probe-dependent=2E)


http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment/4c9cd3ef_c996a663?usp=
=3Demail :
PS34, Line 186:     do_init_tls_wrap_key(c, ce);
For per-probe w=
rapping the probe needs its own key schedule=2E If do_init_tls_wrap_key() t=
akes a struct key_schedule *, as init_tls_wrap_ctx() already does, c->c1=2E=
ks stays untouched and probe_wrap_free() no longer has to repeat part of do=
_close_free_key_schedule()=2E

Please also wipe all copies of original_wrap=
_keydata when freeing: to and tas each hold one, and only the one in c1=2Ek=
s is wiped now=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment=
/f45407b7_8b0c1e57?usp=3Demail :
PS34, Line 244:                           =
                               &run->client_sid, &payload, run->opcode);
No=
t for this patch: once the connection continues the handshake from a probe =
reply, this becomes the session ID of the real session, and all other probe=
d servers know it=2E By then it should be a random ID per probe, in struct =
probe, to retain it's protection against off-path spoofing by servers we di=
dn't connect to=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/commen=
t/2a8b159b_48e08098?usp=3Demail :
PS34, Line 401: {
With a key per probe, t=
his has to find the probe by socket and source address first, then unwrap w=
ith that probe's key and check the request ID=2E Unwrapping happens in plac=
e, so if one address was probed with two keys, each attempt needs its own c=
opy of the packet=2E As a bonus, packets from unknown sources are dropped b=
efore any crypto or verb 1 error message=2E

data is also no longer really =
const, as read_control_auth() modifies it=2E


https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1750/comment/a8971c23_2a5a6d1d?usp=3Demail :
PS34, Line 550:=
 /* The probes are wrapped with one key, so all probed remotes need the sam=
e=2E
Could each probe have its own wrapping context instead? Remotes can ha=
ve different keys per <connection> block, and with tls-crypt-v2 that is lik=
ely when servers don't share a server key=2E --server-probe then does nothi=
ng for the whole list=2E

I think the code stays about as simple:

- struct=
 probe points to its wrapping context, set up from its connection entry=2E =
Remotes with the same key can share one through a find-or-add helper like p=
robe_socket_for()=2E
- probe_add() compares the wrapping too before sharing=
 a probe=2E
- probe_wrap_entry(), its special case at L707-712 and the man =
page restriction go away=2E

Note that a malformed key is fatal when loaded=
, so this would make a bad key on any remote fatal at startup, which I thin=
k is fine for a major version change and actually the better behaviour=2E

=

File src/openvpn/ssl_pkt=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
1750/comment/2e82063c_7a0427b4?usp=3Demail :
PS34, Line 286:  * a reset; th=
e probe reply is its first caller=2E
"the probe reply is its first caller" =
is no longer relevant=2E It never really was=2E That's why I was flagging s=
uch comments before=2E Please teach you LLM to produce less comment fluff=
=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment/9be90a34_f84b=
74a0?usp=3Demail :
PS34, Line 288:  * @param ctx       tls wrapping context=
, from the pre-decrypt state
Here too for "from the pre-decrypt state"=2E

=

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment/5314f1a4_1a027047?=
usp=3Demail :
PS34, Line 302: struct link_socket_actual;
Is this needed? Us=
ed before this in this file=2E


File src/openvpn/ssl_pkt=2Ec:

https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment/0dedaf3f_dce9d579?usp=3Demail =
:
PS34, Line 416:         /* read_control_auth() has taken the WKc off, so =
both are alike now */
Are they? The next commit re-reads the opcode from c2=
=2Ebuf to decide on the WKc resend flag=2E Maybe just add a VERDICT_VALID_W=
KC_V2, like the other WKc variants have=2E


https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1750/comment/efbd0083_dbb7d0a3?usp=3Demail :
PS34, Line 506:  =
          && read_control_auth(packet, &tmp, from, NULL) && probe_reply_fin=
d(packet, reply);
More and more keeps happening in this single statement=2E=
 Split out to improve readability (preferring good variable names over addi=
ng more comments)=2E


File tests/unit_tests/openvpn/test_pkt=2Ec:

https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment/59846d5f_73f97fb2?usp=3Dem=
ail :
PS34, Line 977: 
Please add three rejections: a P_CONTROL_WKC_V2 prob=
e to a server without a v2 key, a P_CONTROL_WKC_V2 packet passed to probe_r=
eply_from_packet(), and a plaintext reply to a client that uses wrapping=2E=




-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I1f9d7b5a5ec19b=
f77c0c212795f583c5ba4c03ac
Gerrit-Change-Number: 1750
Gerrit-PatchSet: 34
G=
errit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbi=
t=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gm=
ail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Comment-Date: Wed, 30 Dec 2026 11:12:33 +0000
Gerrit-HasComments: Yes
Ge=
rrit-Has-Labels: Yes

--pV+ckQYZEWs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 34:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=3Demail">Vi=
ew Change</a></p><p>14 comments:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1750?tab=3Dcomments&amp;usp=3Demail">Patch Set #34:</a> </p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I th=
ink this one needs a bit of rework=2E Did stare-at-code, LLM review and lig=
ht testing=2E Will do more testing on the next revision=2E</p></li></ul></l=
i><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"l=
ist-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"=
><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1750/comment/04246481_f8203250?usp=3Demail">Patch Set #34, Lin=
e 24:</a> <code style=3D"font-family:monospace,monospace">with a plain P_CO=
NTROL_V2=2E As with the stateless handling of the initial</code></p><p clas=
s=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">You co=
nfused me here=2E &quot;plain&quot; reads as &quot;not wrapped&quot;=2E May=
be: &quot;and replies with a P_CONTROL_V2, wrapped with the client key but =
without the WKc&quot;=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16p=
x;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/1750/comment/57b2ad7b_c6d06ffa?usp=3Demail">Patch Set #34, =
Line 27:</a> <code style=3D"font-family:monospace,monospace">reply=2E</code=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">Please mention this in tls-options=2Erst, as admins won&#39;t find th=
at in the commit message=2E</p></li></ul></li><li style=3D"margin: 0; paddi=
ng: 0;"><p>File src/openvpn/probe_client=2Ec:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1750/comment/89cbda66_6b80b858?usp=3Demail">Patch Set #34, Line 107:</a> <=
code style=3D"font-family:monospace,monospace">    int opcode;             =
         /* P_CONTROL_WKC_V2 with tls-crypt-v2 */</code></p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">`opcode&#39; s=
eems redundant=2E You can derive it in probe_send() from tas-&gt;tls_wrap=
=2Etls_crypt_v2_wkc=2E Can we drop the field? Single point of truth=2E</p><=
p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">=
(Also, we&#39;ll need to move this out of probe_run, when we make tas probe=
-dependent=2E)</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p sty=
le=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1750/comment/4c9cd3ef_c996a663?usp=3Demail">Patch Set #34, Line 186:<=
/a> <code style=3D"font-family:monospace,monospace">    do_init_tls_wrap_ke=
y(c, ce);</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; wor=
d-wrap: break-word;">For per-probe wrapping the probe needs its own key sch=
edule=2E If do_init_tls_wrap_key() takes a struct key_schedule *, as init_t=
ls_wrap_ctx() already does, c-&gt;c1=2Eks stays untouched and probe_wrap_fr=
ee() no longer has to repeat part of do_close_free_key_schedule()=2E</p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Pl=
ease also wipe all copies of original_wrap_keydata when freeing: to and tas=
 each hold one, and only the one in c1=2Eks is wiped now=2E</p></li><li sty=
le=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment/f45407b7_8b=
0c1e57?usp=3Demail">Patch Set #34, Line 244:</a> <code style=3D"font-family=
:monospace,monospace">                                                     =
    &amp;run-&gt;client_sid, &amp;payload, run-&gt;opcode);</code></p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Not =
for this patch: once the connection continues the handshake from a probe re=
ply, this becomes the session ID of the real session, and all other probed =
servers know it=2E By then it should be a random ID per probe, in struct pr=
obe, to retain it&#39;s protection against off-path spoofing by servers we =
didn&#39;t connect to=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16p=
x;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/1750/comment/2a8b159b_48e08098?usp=3Demail">Patch Set #34, =
Line 401:</a> <code style=3D"font-family:monospace,monospace">{</code></p><=
p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">=
With a key per probe, this has to find the probe by socket and source addre=
ss first, then unwrap with that probe&#39;s key and check the request ID=2E=
 Unwrapping happens in place, so if one address was probed with two keys, e=
ach attempt needs its own copy of the packet=2E As a bonus, packets from un=
known sources are dropped before any crypto or verb 1 error message=2E</p><=
p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">=
data is also no longer really const, as read_control_auth() modifies it=2E<=
/p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bo=
ttom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comm=
ent/a8971c23_2a5a6d1d?usp=3Demail">Patch Set #34, Line 550:</a> <code style=
=3D"font-family:monospace,monospace">/* The probes are wrapped with one key=
, so all probed remotes need the same=2E</code></p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Could each probe have i=
ts own wrapping context instead? Remotes can have different keys per &lt;co=
nnection&gt; block, and with tls-crypt-v2 that is likely when servers don&#=
39;t share a server key=2E --server-probe then does nothing for the whole l=
ist=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: br=
eak-word;">I think the code stays about as simple:</p><ul class=3D"blocks">=
<li>struct probe points to its wrapping context, set up from its connection=
 entry=2E Remotes with the same key can share one through a find-or-add hel=
per like probe_socket_for()=2E</li><li>probe_add() compares the wrapping to=
o before sharing a probe=2E</li><li>probe_wrap_entry(), its special case at=
 L707-712 and the man page restriction go away=2E</li></ul><p class=3D"bloc=
ks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Note that a mal=
formed key is fatal when loaded, so this would make a bad key on any remote=
 fatal at startup, which I think is fine for a major version change and act=
ually the better behaviour=2E</p></li></ul></li><li style=3D"margin: 0; pad=
ding: 0;"><p>File src/openvpn/ssl_pkt=2Eh:</p><ul style=3D"list-style: none=
; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"ma=
rgin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
50/comment/2e82063c_7a0427b4?usp=3Demail">Patch Set #34, Line 286:</a> <cod=
e style=3D"font-family:monospace,monospace"> * a reset; the probe reply is =
its first caller=2E</code></p><p class=3D"blocks" style=3D"white-space: pre=
-wrap; word-wrap: break-word;">&quot;the probe reply is its first caller&qu=
ot; is no longer relevant=2E It never really was=2E That&#39;s why I was fl=
agging such comments before=2E Please teach you LLM to produce less comment=
 fluff=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1750/comment/9be90a34_f84b74a0?usp=3Demail">Patch Set #34, Line 288:</a> <=
code style=3D"font-family:monospace,monospace"> * @param ctx       tls wrap=
ping context, from the pre-decrypt state</code></p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Here too for &quot;from=
 the pre-decrypt state&quot;=2E</p></li><li style=3D"margin: 0; padding: 0 =
0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1750/comment/5314f1a4_1a027047?usp=3Demail">Patch Se=
t #34, Line 302:</a> <code style=3D"font-family:monospace,monospace">struct=
 link_socket_actual;</code></p><p class=3D"blocks" style=3D"white-space: pr=
e-wrap; word-wrap: break-word;">Is this needed? Used before this in this fi=
le=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/op=
envpn/ssl_pkt=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment/0dedaf3f_dce9=
d579?usp=3Demail">Patch Set #34, Line 416:</a> <code style=3D"font-family:m=
onospace,monospace">        /* read_control_auth() has taken the WKc off, s=
o both are alike now */</code></p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">Are they? The next commit re-reads the o=
pcode from c2=2Ebuf to decide on the WKc resend flag=2E Maybe just add a VE=
RDICT_VALID_WKC_V2, like the other WKc variants have=2E</p></li><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment/efbd0083_dbb7=
d0a3?usp=3Demail">Patch Set #34, Line 506:</a> <code style=3D"font-family:m=
onospace,monospace">           &amp;&amp; read_control_auth(packet, &amp;tm=
p, from, NULL) &amp;&amp; probe_reply_find(packet, reply);</code></p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">More =
and more keeps happening in this single statement=2E Split out to improve r=
eadability (preferring good variable names over adding more comments)=2E</p=
></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File tests/unit_tes=
ts/openvpn/test_pkt=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li=
 style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750/comment/59846d5=
f_73f97fb2?usp=3Demail">Patch Set #34, Line 977:</a> <code style=3D"font-fa=
mily:monospace,monospace"></code></p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">Please add three rejections: a P_CONT=
ROL_WKC_V2 probe to a server without a v2 key, a P_CONTROL_WKC_V2 packet pa=
ssed to probe_reply_from_packet(), and a plaintext reply to a client that u=
ses wrapping=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=3Demail">change 1750</a>=2E To=
 unsubscribe, or for help writing mail filters, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscop=
e itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"=
action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=3Demail"/><meta=
 itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"dis=
play:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I1f9d7b5a5ec1=
9bf77c0c212795f583c5ba4c03ac </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 1750 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 34 </=
div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@=
gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Comment-Date: Wed, 30 Dec 2026 11:12:33 +0000 </div>
<div style=3D"display:=
none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-H=
as-Labels: Yes </div>

</body></html>
--pV+ckQYZEWs=--


--===============0214396651970777842==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0214396651970777842==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0214396651970777842==--

