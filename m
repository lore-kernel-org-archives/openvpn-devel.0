Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13542606A33A
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lpuELtUu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lJiUSEbK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WyoHJekc;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DupSoLhH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xJjqUQb53I9B0IhG7QH6i3Ba/v5CFceFChvl/SZ0ebs=; b=lpuELtUu6jz7YiLLyhBgFNw0lO
	bXEIoRFMXj94P1sDz2ZaQi4zyMifMHtj0oXQKeotDuDQrQkxjYHQDGC1Nx9df6lyNdh7y9GvMCbvC
	o8xbFqwxrEVsTF1DHdZQbw13hTB1XxTXuP3+fXtL1MyNligr7D2Phux4TWsGfiO7R9qo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZVuQ-000000007Ly-1yTz;
	Fri, 04 Dec 2026 16:13:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZVuE-000000007Lm-31Vx
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 16:13:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qLqPXKmq8I87eluw5kVW/Uvwg+G6d5seACN99D7fG4g=; b=lJiUSEbKi4byWelYv1eV6iSxLs
 Wruan4vnY81U7vhoR4szcS4MsFbpPizJ6y1mYKBG1PnCZzUZfVXZdVWvWHB9VxEbvOQeI1hJ3l8Ts
 r3yrxSiPCzPhn41PnWEhq60EdVqyblIR1k+zGDpMLJCwiYbIjCiJejP4njNOvtftskyE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qLqPXKmq8I87eluw5kVW/Uvwg+G6d5seACN99D7fG4g=; b=WyoHJekcbA5iUJn9sMIBRskhuv
 O9bgRjO/O4HGfYG0nRTaOhjBqASB2hQ1PdrAf20v2NJ3ynwuulvtVMvt9TMXotJRECyMq5aZ3x5N/
 5nwzteXK+2l4uMVeoPcs6Ka4tXA+dcr0cB3aP+f/orEovpZ4JD9BfC0fPpW30zmMkZTA=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZVuC-000000005GY-1HPD for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 16:13:06 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so715969f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 08:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796400778; x=1797005578; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qLqPXKmq8I87eluw5kVW/Uvwg+G6d5seACN99D7fG4g=;
 b=DupSoLhHwoQsoARcMKyD5pf46h9tMRwaFwcB2sIT1OFagy+uStYF3L4SJdMZuG7t2L
 TWYRUMHLrSoTai/914rsP12L9gz6/xwSEyXfPxobrdWiuL/ydQm2rdv8TTzzkx/19CHd
 ta0uDT+NQ568FOUlsFg2a4h1Vgk5CKO18cvufd82HFK/PI2cjoVXMSyCMrs4RC48XG5R
 c5CKnwqknpT04VaDBF/n6Sih4wKTrbBQUZXVW8LlR1u9jSnfMIygTw1qTQR5blgasN+Y
 kkj61AImNd8Fgudh01aAT476xv6YU8wHkAtDmsS2UiH0kX7DdV4mMpmS+QzL5/dPTQn3
 3R5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400778; x=1797005578;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=qLqPXKmq8I87eluw5kVW/Uvwg+G6d5seACN99D7fG4g=;
 b=d/3DP0hvEKQpg/W5snj+zvLevdasCBSl1I2s1Uf4Fki/mURtYI/VheTUqexEvZsm6U
 /s6Me7HXzZf3Q9fhaf8WLdJ6Tzk+t149sT6pgwqxeLLeN/7SFaZ/Dx6UUJOraT2z/EQY
 rEWjg2Wi21oiK/HrknjUejb452qex43oqUM9aHl8AtF06g4K+GQDj29utrjLnBxc0GKn
 eMpblhkwY6JDCggGTSUMUBsEWFQbD3lJJimSh4kZFPNQHTjkcMCn10kbE90F+DRYN+mJ
 fj3FYkC93MA4cFQ36nDQFToRd5/PpvIEh4OsoP2Y+4xBTQ0UD9ipDfRt4JjYPVw2XVDr
 jhYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEQ7AoHFjv+UD3ayBCgLJexIelh/Fl1H2QoWat6YyGGwWKMyILmAI4DzPyyT1VaJI4Bzm4q/N8cRAU+Ij6S@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFinLhVPyHN1dXxhwn2Vy1jFuKbEnSMopow50qbqynrfpUjUYHn
 XoHk8DAyu8G7yQ5ihvP4PkkN7/tysyKE7SOf0WeiQTDD1+aEIMt0VFDDpJTU4Cj5Y3dIDfk92Dh
 ZMRlMZujuScuJKi7o7OSnwy/FvPOgK9KspWkiQsFrrh3skZ6eDVpo7mlTIAxp9hf9lcwH
X-Gm-Gg: AZFdTZeZkjiyqSlmWi5RtJzCN+XF1yd4SFfByDqYnz2uigsGln1N3PPj0rOf4vgeRJG
 uoQ9XrJLudpah+fdsdCoAKyi8GLcQda71gQB7kIZ4U3sdPj+34MfNjN7mqHuc2In+WvvrXnZTa8
 kX0cZhIk6nhI+wQws/c8prq32cfbhWCUrvDhki5MDVbnkBGkyJE8g8a4koAoaU3BbogP4UW/2tQ
 2i2Rof1/sWWIQPmazKxOAx8LdOF2Cfkx+U57cea3XpiUvTFcIwyfs4x5ZyiTJNMKsnNmGcqqly7
 YtjeECw79SgYtj5Zp86GBHkwd/VV5SpUOCTkHeOzgv3IGwtsIRUSNSrgzFC9cxN8UrCjgW4426Q
 3rc2e9KxmBSZNFU6NcSo3POUF8dAVoR8hepttZjaCJr04qYwJecas1QCPwmkpfzptM6FXthUp6e
 0E/NzGpia01nSWvx7Rr99fWD2Rur+GNbGqmYuArCqpTExHv8Fb5HVM3rnJEMFST/D6O0/zIKn79
 PnoaxXQ4cDakNuCtHvGObryAchfLNFgsVBRzkW4h1WJAqko3m2vWOA07ODWAc+xFKehbFSPv7oY
 aXwP+JZuei8mjWElZRByR479TRnpyNI0HfTa1GClZ+DK72Qpyx43lf0WzAdq/cF/5ImOa3holVx
 eD0Ep/irEfilWrSiHwbXmnN8j6IZWg6pGFfN2R+Ar+x7wcOEM5kymDJuI8YZwItJCBElrPr76Qn
 Exb0sK4QF1t++pvTU=
X-Received: by 2002:a05:6000:2f88:b0:498:88f:14c8 with SMTP id
 ffacd0b85a97d-4d1e9b2085dmr6134485f8f.9.1796400777655; 
 Fri, 04 Dec 2026 08:12:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ab8sm6177992f8f.20.2026.12.04.08.12.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 08:12:57 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 16:12:55 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 30
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: 6680668eed8bfc4689a042fa34a6ab76d7ce27d9
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 16:12:55 +0000
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ddfbe4f20fbf2fa3228178473a3f06dc10a74d5f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZVuC-000000005GY-1HPD
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add probe
 request lookup and the probe-reply decision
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
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5967462283996718499=="
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5967462283996718499==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="wNpIhIyrEJY="; charset=UTF-8

--wNpIhIyrEJY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld, Lev Stipakov, Ralf=
 Lici, R=C4=83zvan Cojocaru=2E

Steffan Karger has posted comments on this =
change by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742=
?usp=3Demail )

Change subject: probe: Add probe request lookup and the pro=
be-reply decision
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 30: Code-Review+2


-- 
To view, visit https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1742?usp=3Demail
To unsubscribe, or for help writing=
 mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

G=
errit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
Gerrit-Change-Num=
ber: 1742
Gerrit-PatchSet: 30
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf =
Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipa=
kov@gmail=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-C=
omment-Date: Fri, 04 Dec 2026 16:12:55 +0000
Gerrit-HasComments: No
Gerrit-=
Has-Labels: Yes

--wNpIhIyrEJY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, Lev Stipakov, Ralf Lici, R=C4=83zv=
an Cojocaru=2E </p>
<p>Steffan Karger has posted comments on this change by=
 Lev Stipakov=2E</p><p>Patch set 30:<span style=3D"border-radius: 3px; disp=
lay: inline-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">=
Code-Review +2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1742?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; =
padding: 0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1742?usp=3Demail">change 1742</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: open=
vpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c=
2f68c30 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1742 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 30 </div>
<div style=3D"di=
splay:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: F=
rank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: St=
effan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"=
> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; =
</div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@ma=
ndelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev=
 Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;fran=
k@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-=
Date: Fri, 04 Dec 2026 16:12:55 +0000 </div>
<div style=3D"display:none"> G=
errit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels=
: Yes </div>

</body></html>
--wNpIhIyrEJY=--


--===============5967462283996718499==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5967462283996718499==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5967462283996718499==--

