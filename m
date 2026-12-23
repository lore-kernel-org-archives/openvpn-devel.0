Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAE7606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=m3j4uLxQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gxz85jV5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NQgu3Loh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WdnYAKMw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YVNmEo+SVOoypVm7Rjx2XYQQdwdbt58aFI2XwnS9hYc=; b=m3j4uLxQhMzKn9h7ubsZwaeaoY
	OGkX+7qoRdzWPaXKuOw7OXJWuuJLUev4Jyl7mZ9ifhFxhj8I15WYyeIwMKefVuvRrETIMAwBx2y8z
	RzVlKIuxXN5EdGK+P6rRXo+mjQNOqG6yz3EI+EsHxpyEFkiHErOzvDqvPAcWqHeduOn8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgDlr-000000000lY-0ZbO;
	Wed, 23 Dec 2026 04:16:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgDlp-000000000lS-1W0C
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 04:16:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Cx38POvnVmgyTsOrAdA9Ave75NwlcAAMHy0b/ofEjsw=; b=gxz85jV5uMn2sxjXfxobiiPNvB
 l9TyS9RqqvVoESy5PWZnhp5rwVoqbD5y2APyd0ALnxWD6LSb+8RWBXMTk9hyYPA+AYChqwWOGy/JG
 Ebaw/GUa+sp1Cbvq3hpY5v/h22qG3b/UwuK5bUzczEPwQCqZCt/cnNR/DortAQEfsDqE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Cx38POvnVmgyTsOrAdA9Ave75NwlcAAMHy0b/ofEjsw=; b=NQgu3Lohe3mzjXTPE7As6xbSt/
 HBUb6E8vext5pr4KnBvOMaSnEQD3doYTexJK/V4qcGvU5bKxW82nM4cvrS97KU6CMSwN8rh2sVwfm
 WXJ0AOWZ2BR4UUqlG4wBohFgzBYxVTn69MTIhxYGmcThGRyy1S9/p+WcM7dMj8RPp66M=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgDlo-000000000CR-2JWL for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 04:16:09 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4efee1d20d1so751467f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 20:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797999362; x=1798604162; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Cx38POvnVmgyTsOrAdA9Ave75NwlcAAMHy0b/ofEjsw=;
 b=WdnYAKMw3EloTuyTAu8+KBnlf6vScFXlD++Em8RsCeXv29+TZXQAuMw+Fa9UEUlNQq
 FTeqSD5S7e7d3XfeDhIywSdQSK1ONPKEFcpjRoZ62Dq6/KcezAILXiT1qq6qDjEqO53Y
 1Fj6SNye4kK2AepIfQy+dTQdAS8DRVwKsjw20jPmi2nhe29ppwHXntX+JwCHIz6feu5H
 0bpMlgmTV+/WUPLbBSW1e0T8itNdjDuNoR83bR7aSgKY1cJRSM61Tlxbqb70aVCmOOIH
 C+SG0W8mcDS2eklimc+qz/M5kDreK7hn7qhKVlEqIrAykmbRx7fEzeALsNLXr9sFdCDp
 q5wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797999362; x=1798604162;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Cx38POvnVmgyTsOrAdA9Ave75NwlcAAMHy0b/ofEjsw=;
 b=DMMrq/mF69xN5s5nnSXm4luqzUtwO/ALB8qye21TOyzncIel1WuA8i+cbuI/xpdwd1
 Ju1n8Ay6ladLaRqmoihlzeVKlrtXnY2VhYag1uyfvG/TDVGfetj2u6kV3n9XUTIvlngR
 hM1v4Y7dDenq6bbe9zvw0IjeEwihPaGdx5iygXGAkizmvuaB/1uBdv8VZ90Xmgp6bH86
 HvbG9zaeLhotNwrfC/EWDDYanOyWOqTK0QumXHAacnpEn2ZX0MhitilvfE21lLifxc3Y
 LFDKjga78hqxSjccLUkQruMkk68RkIzP0FJgLh0wVlEcEy81R5BDF/AtOFpPhKp7cvnV
 q2wg==
X-Forwarded-Encrypted: i=1;
 AL+hErGV2DGsHoS573AWVoV0Y/IiJ6XOdebO5N8KjADtNTm3N+nG/B/gpuZQfbJ79nEEYK4wG3OGckEy6kYCbS0Y@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEvg4rYTwX4H1+lB2nuhEl2+GsxUMgynCCyAd4Z9Fv78fVaCrvF
 517TW/Fw71fB4ZO0zbfOA8xHsnYm9Qdo0ek6mAVYKHbZ/DQCk3jXhY9hE7HXNM+FV22LtIsNGN3
 WrKG3Cq220pvgBbf8wySffzAWkrPDfOoxjDjngokljs1ykV2HohhF86wAdqdU1YihyjWiBAmMV4
 M3ahvsbw==
X-Gm-Gg: AZFdTZcocyjMo2yAQpQZlUPxA6vnjTXgxN3OoQfqI9GG+WUcXZ5AUF9JdpRHaS/hSwH
 9BHSTtnDBgf3TLv9/jWlkUEzJqjyHIjRUc9q7O5X3FHVygEm7NWF8o115PF5SS7tO+GkUvzTaPv
 6AMdutie2lBq+Heilp/Gy2e1GSDNi9se5KCp6Jrkm5UdKsUygyhZBVTCLrG5s9g31kz7VTi6h8B
 dLHcYYB/Gc+ZJ0Ngity4T9Lr44DWG17rXpQLW0f7rlRNCCtlKcMaS6Ep79v8Pl+/uFlnVPOO3sk
 QGXhvzJ8An5zz7DZWVfGDl93KXqzXciYITGlHVUJLUtdH+nVioQJChEwsJ3fm6DHCaKfM+EcSE9
 qkmyVjyCDEpb30VBuiAVrMqg4DxgVstxni7+wIkLOvC4qdklAFRl5SqY2CZAjl44yPwLxbuvMWl
 5bYkRDDhD3CNtzkjCSr6081oC4e32VpqTeUAs46762TD8BSg0imJ2Q0M3RlOKqiFO8J9HGbn3d9
 7pviOXiyNqdI6VqUqO7FKQAuufmZocEoPts3Nvrr73lQgfulLRx2YBVPqLPpveXPVuLSwl1ofSL
 p89TcEoxZMZVf7frs5L5hw0l3Vh2KazSlBH1LpKOIIBwMTXfFJtabac7fWkXoNgAphGSEmVUhj4
 kvllhxxC88Kkh5q3Ou1Ns+PLGGULNFHHXpsxGlA1w4j4yWd/8tsPeew2KUxxSbnG2tiXaQwGK2c
 fClLN84G1A/61f+qgRUo4erI+PtZ1FZg9D4uw0VkO6nNrTb+pqIb02gYhaCCHY
X-Received: by 2002:a05:6000:40c9:b0:4ef:ce28:37ed with SMTP id
 ffacd0b85a97d-4effe7bd6fcmr7303008f8f.27.1797999361467; 
 Tue, 22 Dec 2026 20:16:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1420635dbsm1460855f8f.22.2026.12.22.20.16.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 20:16:01 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 04:16:00 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 406a2242b1d2f565007130fac1cd80996e50af21
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 04:16:00 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b436fc67a3c61106d04c7cf7ad7f1589299531ed-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xgDlo-000000000CR-2JWL
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1712477659689730821=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1712477659689730821==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="t9WsdYQBqUM="; charset=UTF-8

--t9WsdYQBqUM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hansae=
m Wi has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep crede=
ntial, key and config file contents out of stdio buffers
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5:

Patch Set 5: reb=
ased onto 2451 PS3, no other change=2E With 2451 PS3 underneath, the user_p=
ass, misc, buffer and options_parse unit tests pass under clang -fsanitize=
=3Daddress,undefined with ASAN_OPTIONS=3Dsymbolize=3D0 (make check, so with=
 input/leak_suppr=2Etxt), and LeakSanitizer reports nothing=2E A gcc --enab=
le-werror build has no warnings and all 17 unit test programs pass=2E


-- =

To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail=

To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eo=
penvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Proje=
ct: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010430d=
e3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 5
Gerrit-Own=
er: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ed=
e>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC:=
 openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <g=
ert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Wed, 23 Dec 2026 04:16:00 +000=
0
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--t9WsdYQBqUM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Hansaem Wi has =
posted comments on this change by Hansaem Wi=2E</p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Patch Set 5: rebased on=
to 2451 PS3, no other change=2E With 2451 PS3 underneath, the user_pass, mi=
sc, buffer and options_parse unit tests pass under clang -fsanitize=3Daddre=
ss,undefined with ASAN_OPTIONS=3Dsymbolize=3D0 (make check, so with input/l=
eak_suppr=2Etxt), and LeakSanitizer reports nothing=2E A gcc --enable-werro=
r build has no warnings and all 17 unit test programs pass=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">ch=
ange 2448</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem =
Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Comment-Date: Wed, 23 Dec 2026 04:16:00 +0000 </div>
<div styl=
e=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: No </div>

</body></html>
--t9WsdYQBqUM=--


--===============1712477659689730821==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1712477659689730821==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1712477659689730821==--

