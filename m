Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A011B606A338
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SPoNZR9q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CQNljgbG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lo6Q+H4+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JETh3LkH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mhC0AAhtfURvyN+uObBLVmtsHSXclO3PaEbzLVLPt3A=; b=SPoNZR9qtZ50KUA4nAygp7SkhD
	jm8bBoxQNAk71E26hIiy+btSbl3UPdeUGXB6g79TcsoAC8aGaiE8nTLqGBsVDCwZli7P6WPtkqV78
	N8xuYmY6HHeX55mtmSNros4rBS53jqobu58WOef60ACkNNrjc/s1z8qIUIL/MOb+H7mM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZcV-000000005E3-27v7;
	Tue, 15 Dec 2026 20:59:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZcT-000000005Dx-41cD
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:59:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A5FG6qg428py9vLQc5Wl8iHpzxSlxSCO+SrRH+ZRYyE=; b=CQNljgbGWGrBA4NpCAFoY71Bjb
 E5lC6/twUvywt5ZBfz6ZDlDUc0PstKWQ5npYBuoQp+iHBsgQf5GoZzAVfrwqG1so2wCUkU9Dlpan7
 nSpU+4N24SFk9+fd/8RxwZ1RTLx8C/KqbbcB7BF8Llk7SqFNTnj0EU5C4EUbo+FMP1iU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A5FG6qg428py9vLQc5Wl8iHpzxSlxSCO+SrRH+ZRYyE=; b=lo6Q+H4+dnUObhVkZESUpaeHuu
 zb513p+J2ab3hwMKGnNIDN17JV5vZgrCHnVaIHx+/ddKaTqsz0/oT9mKSoQJhwmk6ol4AbcXYAZ/p
 Z7aCkBYm/AB81aV1H4qco1wtxxJcGHS8+RVhjmPoSJwE1HKp1EIZ/qZdhB10Eo9o/T2g=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZcS-0000000065e-1ESZ for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:59:33 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so956848f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797368366; x=1797973166; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=A5FG6qg428py9vLQc5Wl8iHpzxSlxSCO+SrRH+ZRYyE=;
 b=JETh3LkHW7hqipdHnI660totsr62BJ/a2HFW6PbUvo0b/g9hco+wvB9J+tpuxGOlYL
 JoAcqmEFB4sz1p3nGoWr64dJvi8zs6IcDkb5wUiLNV3ZZo2JkP/F4kmTFNJoWEOwc0i2
 Okcd7Z30Ji3A1gO+i+uJSFkjcXTMfB8vukLM5F+gyvj8k3mjEo+1wJe7APlOpk3QnW3N
 IWJKkteNoLser3pex3oTazP0xDhYWxWwCu6iL1jU3DUVgWo/0fvVU+ufSwzpbtJ7uXCp
 GWpZyegdxWH/X95+VylNYnB1gnLhwOxiFl1LB3S98G5uXgUKc9FE/XCEoMjYBY+GoY0q
 OdYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368366; x=1797973166;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=A5FG6qg428py9vLQc5Wl8iHpzxSlxSCO+SrRH+ZRYyE=;
 b=1b3dh5XLT7kNyNHgxigE5CYFuySiqKGOtB9jo3MUt1YeazJr+/t7wYFT03XEY1zIS9
 YqAG6lwqZj6t055gSFog2/XFnJvbAw1vaaUqP3R/VtaG2ODCKp61ZZaYe4zCdqROegww
 q4B7pOoWqRabFkdA04oam/tFYHQaPzU1YAHbgoANuFToiPflWj62LW09cyLSb0LKWrht
 AtM7w+RqN5nh6BpQvVYx4DnzmTrJytGsjBR+L3JeY9T+7i8swfskUPtxl82Zu22k83CA
 tq97JgtTT2BFVl4umRVxhV4AHuG3CVVf+Cd5oZcVDJjupTucGWa+43YWFIDjyeHrH/aL
 xCJA==
X-Forwarded-Encrypted: i=1;
 AL+hErHgPS4XsQ9C2Xz1SxAn0CKcGzQRXU9rQ8vERMB4ZMo9YA5aSDC6+dPcc0uHejBjQK4IAHa9qNdgBSEco+La@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF/z2WtCEYmTfCbZpQJzxUROX9YFsnZ5sz2Ws85GDRNNx44S6+x
 cOVT34olzyiIgAC1ldkEWey8WZ0LG1v9fxKacL1Aj8I+rLhwnhVszJUbJD3HlprRumFiY6oqT+F
 1MVe7AJr7xsgXSD/jzqXVM2rsdkncpe7Dm6JXFwb+da/cMr/Djq/+MWBo+DU6bv3X98Ag
X-Gm-Gg: AZFdTZezhNnof9loHZpdAI2gIdrE9ngWIXA8I/r5fpK8D6CeZClbYbxnm9IRniX5oQA
 Ei4X3Y2Uy57KJIUQTfa55nmPCtMfqr3prMrXs00T1wxkZ32phkBdtROVQw4zBQLbgOIc1Gw5726
 81v6peLApbaNadnF4RbjMeMtOVxf/ybNm/2Ut4EF7+eLWNrMzN+U9ozkGO9c56I18+Mn3J8yYx7
 OrNySemQrP++oOg8aZPXu/K1ys1A9i3f0B2e7gS8jJ8xrqdG+PslIRfPTUfEe65yF+dpeQEUe4B
 DPWDNX/EL4HoJ/8loeFV0DOKdtNWJPZeHMScwWmGsSxiorJ+FYpGL95/vTk9p0PF+C3apI/eQ0/
 4B2wxaOcXcjZPw98QjsrlLl9fBC+wg2uS6fAKt2Rw/yt4s+CnQNT4uJ32caAdWsvFNNCS3K2tyU
 1ctCn/QFlvrQh9G9l+/9Fan1euf3G+Wxg7rywc5ATq/2JWGuhxz6O8dYkZek5W/k2CDL/xckVAZ
 lpXAW86zbq4pWwl+v86n8hmjS2uGjoyGvtfTpXCS8UguL89EN4EEgv2utIBn6NQ3INu/XRl3yuh
 DQtZcjPWcQ5mkcdZUPisl3IFygWMnXaOF1T1lxvD8CbgmQkdNoeaXuJ1YK4k0dmXF/GHcZlDFqE
 KRak74yIKCxGHyYk+w+uomzfxUTHOICwR2yxByBaogkdL1Bz/2b5pJoZWVQwcufOah179nI9SO3
 zUALsB6iTlQt/b0LCgNuaPRg+WClgb6XC8V8qmznhYTO3WpG0li8UJ/3WLFKI=
X-Received: by 2002:a5d:5d10:0:b0:4ab:97ca:c110 with SMTP id
 ffacd0b85a97d-4ea5c232a5emr796855f8f.27.1797368365652; 
 Tue, 15 Dec 2026 12:59:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c7f27bbsm786848f8f.48.2026.12.15.12.59.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:59:25 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:59:24 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id18f39e6310a85b372c638d982f6dfb79d697760
X-Gerrit-Change-Number: 2439
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2439?usp=email>
X-Gerrit-Commit: ed5086162fbdf40abf12cd4129deed1d2f7bd005
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 20:59:24 +0000
In-Reply-To: <gerrit.1797367928000.Id18f39e6310a85b372c638d982f6dfb79d697760@gerrit.openvpn.net>
References: <gerrit.1797367928000.Id18f39e6310a85b372c638d982f6dfb79d697760@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzY3OTI4MDAwLklkMThmMzllNjMxMGE4NWIzNzJjNjM4ZDk4MmY2ZGZiNzlkNjk3NzYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b979f0abe83c3eefadb21751a0acc3fcad7d7b4f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZcS-0000000065e-1ESZ
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: options: let a
 later --crl-verify reset directory mode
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9127975338649963774=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9127975338649963774==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="nKMGhqBZMSw="; charset=UTF-8

--nKMGhqBZMSw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2439?usp=3Demail )

Change=
 subject: options: let a later --crl-verify reset directory mode
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Rev=
iew+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2439?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id18f39e6310=
a85b372c638d982f6dfb79d697760
Gerrit-Change-Number: 2439
Gerrit-PatchSet: 1=

Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Coj=
ocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Comment-Date: Tue, 15 Dec 2026 20:59:24 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--nKMGhqBZMSw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2439?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2439?usp=
=3Demail">change 2439</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2439?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Id18f39e6310a85b372c638d982f6dfb79d697760 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2439 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Tue, 15 Dec 2026 20:59:24 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--nKMGhqBZMSw=--


--===============9127975338649963774==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9127975338649963774==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9127975338649963774==--

