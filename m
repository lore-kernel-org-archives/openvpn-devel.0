Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4012B606A33A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=e/zjXBlp;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eCklxq8S;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gVWYSn3N;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LyuBWrlU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QyJCEfgTEa0a2JuMHD0aPfN0q5hYEapA6pNN2yliYG0=; b=e/zjXBlpU6+nObG6J14vK3WM5p
	t4eiSSH/vKc7edeyLzCTum0vp7h3UjLvaVNji2cEQeEZAD0z/2xbkcV0DTwUZSILYmc9XZmFi5xzr
	Y1MKwlXNmLm+UH04DUNfADknTOYz09MQ51Ug17+uxEWuN2m2GJi6RUepgAYrDyaFHEDY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfg4y-000000000e3-25yN;
	Mon, 21 Dec 2026 16:17:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfg4x-000000000dw-0Xfm
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 16:17:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=meS4IUUw5KHXvFg0e+g6t4BPdn/Ax2fzSO7Llw+7YH8=; b=eCklxq8S8LGNXxP0Oq994/ShB+
 O2BP4k6XVSmYRz/IbPj924ZpkTjaUu1aBY6a7tun0gay0n6ltyzFkpSlOsd8ZbXmrs3LyYRksMkMc
 LJXlhm64+GYipiXaiFbsggmz1xitByYo9uoAi3bDlInRbqk1P2XqfHiIw9VuwO1xUXy0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=meS4IUUw5KHXvFg0e+g6t4BPdn/Ax2fzSO7Llw+7YH8=; b=gVWYSn3NsICYjkRKIX6lV8vHpZ
 ttAQW56JTXC9khhxcVb0u9Sf9Z59vpDfS4UbYbhjrr/8+oDAjdIvgaQjNlTBQnJiqcWZGeLyuFp1S
 jj0EBwSGygXUDlI8nRF0fNR6bYb+k0gd5jtHh4DrIAdN8q7fxCVXY/h3cxq8zpm9qXJo=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfg4v-000000006hj-0gzA for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 16:17:39 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so239688f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 08:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797869850; x=1798474650; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=meS4IUUw5KHXvFg0e+g6t4BPdn/Ax2fzSO7Llw+7YH8=;
 b=LyuBWrlUry7BxZQzL0ryFll97dwRRBOcQWXuZFAigJohbf/+cgiWIMtpBn0VQaDj5e
 c0T1mXkoud33KY+CrnrCr+qjzujoP0g7l6Tt37EZVp9RFuoOd+BDmJJqehOwPnjYu3Wd
 EwcWZ5fyB9rD8Mtemk5uHuq2QIWWXkpVB7P0E3VdOwHNTp63lgZenHS7OA2tiHFzgWzx
 fF66/vKp64g7Tq4f4HFzOFj+O3AfIF4xNWrS92P3Lb4GvWJWdgUTV9PR5URcp5RnG6G7
 mUyTcbJ6rB1/9YTZ+3Au7iuvyPpvfKNHnHE+AU7VqO0RnFTHksQnc6zrrxwk8aaAwwwq
 nT8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797869850; x=1798474650;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=meS4IUUw5KHXvFg0e+g6t4BPdn/Ax2fzSO7Llw+7YH8=;
 b=offIfPU3g94oH5OXfRYA81VbobD+Zl8q7bfF/S0V97yu1KkOO5E7kL3pC3Xn/LPVsr
 KSwxoOv6Gu9c/wUi2KIZ+yNZLfduGpq+cIFUyUFiROEIw6FSUZGN+2zhSk1Ffe8m1jvb
 7fbJFBETjTvRHK9HLAKtYkTnXX1vIZ+Rad1d8yNTfVyuuAMw/v8vM6B88ZD5UGM4P1BL
 QcWH2XcniYN8W6v8aihvOazY/n229lIETJoNXiRtVqTtbqUs9ClEw728Nf8nXEEOWX3E
 OPiz9mFFqYTRutImheLRQ7wa3zA9bCAPtBKvGxkO/WASdvCfHoY4n60Wnpbl8rmFn79D
 N1zA==
X-Forwarded-Encrypted: i=1;
 AL+hErFailotk62lIk7BqHBC9258L8VhIMcr1qkakcZyuV2SdTKz6y7PIS9ZjfxgSmVAJGeBsu8/gIr4xbWoLsNb@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF8hnqjxKNt4469H0b59Z8kSLWLtLFNFfH1G0an5NAxtSDCApe6
 Q7RScnrJKRlBM8++C4QPhWobfPrESUCarXNrmmQDYglqnV8L9JwR+AGAiLGp4Ek5kvwiLgOuU48
 h3orxt2jmb9n4nPYwG9Cey5zjFVg5f4jnsbGJQJDloJElAQe2WykKj0kXZhdhNVH1DC/f
X-Gm-Gg: AZFdTZeDv0jD8xh3IVNeDy6mkccaV53nH59PQjaxvJwR0eetYXSkO8LxB0E5VR/PHzP
 ecs4cEjj7WboPcC+cgzwAcR1Jvt98siO9rOzU/2ZfHfhXNA+xgcBUokOlXcYKejsuCd9D25DfNf
 4o4Aj2xad7eM7MRh0xs7Dd2vDdR1boio1cU+RsqzVof2dosuVdchHXqLVW0r7BOZ3Sa50QdHZ0C
 o3Cw3AnVcP5JXrAdT/Sv23jQybrv5cgeKhg1PImZdU2vdrH/Q1i2NLfoljJFe5N3CImr0V5D3cm
 bIyUi6FKDydEhoDRJiE4BXSvhCwCR5H9/HIupw2kiolLid6LtCrAC0jggEEFVHfkrCvuX+WDzF2
 lRGuIbb9WCRMqTmZcDmQVgf9w31HTG7dqiEnH2ylYi2fgBVnkfXU40l/I5vyCE/vhVD0wRdxC2n
 S/gW23o4Gth441EUrRDPk/J+BVkjHX6v59BSsmE8dQEOwS8nYfxTh/nXZgCW5QWuR51/1vgkIfb
 nKZussBKotBSaJff2wrx9jWI7NJfUVHFWSlURV/gF3WIbox0MudYm9bsHD5nIf5zq8oCBi1oLOp
 tcMM3CdUg6xyWQ9JKTHv7FiiTGYnDV6vAY4KgQBnKcMsOAtki36UTsl1wcDMyJZ1hPip/qz0H/1
 c1CQmN6wNAa/sS8t/0SUhMGR41TPPcKenj1oJADUmK0i4fxL7GvphxFxv44cDpvMpV4ZQAHeIaR
 Aazl82h7YwlMYKqY7y63H500u/mlc5TmvxpsB/wg==
X-Received: by 2002:adf:e013:0:10b0:4e2:b53c:87b9 with SMTP id
 ffacd0b85a97d-4eff7c29f96mr768983f8f.25.1797869850150; 
 Mon, 21 Dec 2026 08:17:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cceeb6sm17328397f8f.49.2026.12.21.08.17.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:17:29 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 16:17:28 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I2fd7d973be9a1eb90ea201b2278be73e6ee6f27d
X-Gerrit-Change-Number: 2052
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2052?usp=email>
X-Gerrit-Commit: 7c3b3c27e2814443ff37e0e87102a0f148ec71ee
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 16:17:28 +0000
In-Reply-To: <gerrit.1793096063000.I2fd7d973be9a1eb90ea201b2278be73e6ee6f27d@gerrit.openvpn.net>
References: <gerrit.1793096063000.I2fd7d973be9a1eb90ea201b2278be73e6ee6f27d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDk2MDYzMDAwLkkyZmQ3ZDk3M2JlOWExZWI5MGVhMjAxYjIyNzhiZTczZTZlZTZmMjdkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ec5dc499f70393daa58bc912d3c32126fb9df05e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfg4v-000000006hj-0gzA
Subject: [Openvpn-devel] [L] Change in openvpn[master]: transport: introduce
 transport API plugin codebase
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, gianmarco@mandelbit.com,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8378307850523574665=="
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8378307850523574665==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="aWCx0mSXIgo="; charset=UTF-8

--aWCx0mSXIgo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Gianmarco De Gregori=2E

Arne Schwabe=
 has posted comments on this change by Gianmarco De Gregori=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2052?usp=3Demail )

Change subject: transp=
ort: introduce transport API plugin codebase
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(4 comments)

File include/o=
penvpn-plugin=2Eh=2Ein:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2052/co=
mment/dc265da1_2291ab4c?usp=3Demail :
PS1, Line 798:  * retrieve a vtable s=
tructure to be used for binding virtual sockets
vtable is a term used by C+=
+ to resolve function calling with inheritence=2E I would try to avoid that=
 term here if it is not the same to avoid confusion=2E


File include/openv=
pn-transport=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2052/comment/=
6f2ec8c9_da2b4a5e?usp=3Demail :
PS1, Line 102: /* Implementation extends th=
is structure with state=2E Implementation is normally
By Implementation, do=
 we mean the plugin/transport plugin or OpenVPN=2E It seem OpenVPN by the s=
econd sentence but this is a bit confusing as comment=2E


https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2052/comment/71ab4793_af1e21e5?usp=3Demail :
P=
S1, Line 128:  *     pump call, before any further request_event calls occu=
r=2E
Does this actually specify anything? If there may an arbitrary number =
of update_event between pump calls, this sounds like pump and request_event=
s can be in any order with any


File src/openvpn/transport=2Ec:

https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2052/comment/e1855f65_8019e3e8?usp=3Demai=
l :
PS1, Line 72:                 vtab =3D p->get_vtab(OPENVPN_VTAB_TRANSPO=
RT_BIND_V1, &size);
What is the reason that we call this function with this=
 magic symbol? Is that part of some spec or why are we doing this=2E Withou=
t comment, this feel quite arcane=2E



-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2052?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: I2fd7d973be9a1eb90ea201b2278be73e6ee6f27d
Gerrit-Chan=
ge-Number: 2052
Gerrit-PatchSet: 1
Gerrit-Owner: Gianmarco De Gregori <gian=
marco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Comment-Date: M=
on, 21 Dec 2026 16:17:28 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: N=
o

--aWCx0mSXIgo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Gianmarco De Gregori=2E </p>
<p>Arne Schwabe has post=
ed comments on this change by Gianmarco De Gregori=2E</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2052?usp=3Demail">View Change</a></p=
><p>4 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>File include/openvpn-plugin=2Eh=2Ein:</p><ul st=
yle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 =
0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2052/comment/dc265da1_2291ab4c?usp=3Demail">Patch Set =
#1, Line 798:</a> <code style=3D"font-family:monospace,monospace"> * retrie=
ve a vtable structure to be used for binding virtual sockets</code></p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">vta=
ble is a term used by C++ to resolve function calling with inheritence=2E I=
 would try to avoid that term here if it is not the same to avoid confusion=
=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File include/=
openvpn-transport=2Eh:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2052/comment/6f2ec8c9_=
da2b4a5e?usp=3Demail">Patch Set #1, Line 102:</a> <code style=3D"font-famil=
y:monospace,monospace">/* Implementation extends this structure with state=
=2E Implementation is normally</code></p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">By Implementation, do we mean the=
 plugin/transport plugin or OpenVPN=2E It seem OpenVPN by the second senten=
ce but this is a bit confusing as comment=2E</p></li><li style=3D"margin: 0=
; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2052/comment/71ab4793_af1e21e5?usp=3Dem=
ail">Patch Set #1, Line 128:</a> <code style=3D"font-family:monospace,monos=
pace"> *     pump call, before any further request_event calls occur=2E</co=
de></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break=
-word;">Does this actually specify anything? If there may an arbitrary numb=
er of update_event between pump calls, this sounds like pump and request_ev=
ents can be in any order with any</p></li></ul></li><li style=3D"margin: 0;=
 padding: 0;"><p>File src/openvpn/transport=2Ec:</p><ul style=3D"list-style=
: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2052/comment/e1855f65_8019e3e8?usp=3Demail">Patch Set #1, Line 72:</a> =
<code style=3D"font-family:monospace,monospace">                vtab =3D p-=
&gt;get_vtab(OPENVPN_VTAB_TRANSPORT_BIND_V1, &amp;size);</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">What is=
 the reason that we call this function with this magic symbol? Is that part=
 of some spec or why are we doing this=2E Without comment, this feel quite =
arcane=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2052?usp=3Demail">change 2052</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2052?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: I2fd7d973be9a1eb9=
0ea201b2278be73e6ee6f27d </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2052 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmar=
co@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-=
devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div=
>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 21 Dec 2026 16:17:=
28 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>=

<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--aWCx0mSXIgo=--


--===============8378307850523574665==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8378307850523574665==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8378307850523574665==--

