Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6145C606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=D1pSpnQr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UurOjg3P;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZppoInO7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZDiIuvmj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wmt6+z5bpCeFz1OKBTfW2VEa/40AULJDOvxqrByZmFo=; b=D1pSpnQrH7iNTf4N48l1ir6cFZ
	bImW4sHCWZgw89NH1nO5kEUDH3+7H7/K4kl2pxDwb+DP9GOyh4K+PxJmdjweA/oFyd3J89VLuRnfu
	N3BON6atN6TCb1m/KZrJE8XRQpNDkHALRVQhQ6552SH6UOLnRzfvx6KUCGEhwIs6xOMk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfyex-000000002R6-1C2i;
	Tue, 22 Dec 2026 12:08:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfyew-000000002Qu-02Kw
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:08:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GtuY+nuzvHkkiGTOCrJCApiI0dO+bTOX0a5JbJUzp34=; b=UurOjg3PkrgUR+3FAOQzkNf+an
 r5WBed4COTKYDI3CFfdLg6z3Uh6EmX9FyV5nLitFvpMJ4tniQh2EKVhqrPZNnWgNx0zW22zNQ+MPg
 GYkM5VoRAYv8un2qCI063T3c3h2TfVzWRNuWrqkggD8YmL/GAncWJ5PtFj573VFWgWCY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GtuY+nuzvHkkiGTOCrJCApiI0dO+bTOX0a5JbJUzp34=; b=ZppoInO7JosyzV9JCTMlvYkd2M
 CG8HyisXw/DomeIWkp5jdeUqOFTajndkf/YTQuRxThWsRkPlPPA8kW+t8xgMPfj5oBSlPqbnWAxUl
 lsSkBKypK32SRUrxIqqElfjyRdMaPmhoZienXUFlRaE83epg62yEspvHlmEliheWyHds=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfyeq-000000008RN-39BN for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:08:01 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so525119f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 04:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797941270; x=1798546070; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GtuY+nuzvHkkiGTOCrJCApiI0dO+bTOX0a5JbJUzp34=;
 b=ZDiIuvmjbmbUPlK0ZJW/H19dn9AG2K4uBVzBHnQtZZpIKg9hQTFs7XxZSHYlcQq5Ok
 mKGKSi8c+j+wQ93LjgsFjQwp8k1EAxKEzsuajPHAzdMUlv1RfpCUYErliKNReoFCCRGd
 K6dPecAUdrt43lDtp88btdDj5eVJ1ns00BOJMvq/rM2r8KBR4JDN9R6YBLjijGzzlyzp
 6zttbJCHOuexwiFttWD3Lr3mTHyla9/auYvja3poyb2CvPmeAfv4PKKuAx7hY4wk+Y/t
 vV2yxshl0I1coTiEHD16tl+T/P/k51mJ1CK6ibg2zFA0tV6SlEmq4iIHPBi0E0SE+x2W
 2U1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797941270; x=1798546070;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GtuY+nuzvHkkiGTOCrJCApiI0dO+bTOX0a5JbJUzp34=;
 b=DxzLlKsCa3CLZt3B2inEUQgDifAEPnMA2l2d/73UOLakWSzqFzlPeljh3156XMdZKz
 HrbtacEFmrKvsMJEge+eGO9cLHOva39rGjLyKGtJp5ldBoKCMP0iebDYg8T0GbZCzyL6
 cAF7gJTMZvK6UAlnWrHLHFkR5FJNr8gWTCCfnTmz/lLUibyMP1BGkhJ2Xvh0ToKqrMD4
 Tod/cEJ4RuSwPJpRyg381BiGoBRJNFI4PoJlw6BgcfjYglLQ0AUF1nfzCcMd7CiWIh4x
 MsoHNKy190YpAnSCMDQ+zDEb+OphjFLoeAlFZLa7QiYbyvq+IvTnu3Nm6x6rL9uge0g+
 uhBA==
X-Forwarded-Encrypted: i=1;
 AL+hErHOaSz8IIDA10oSn/aEFzUPfJcu0lje2jFwSrNqoUrNRceALY8db2AYDFBbBBwNfc4ap8lwDE+ZBnVvEVGg@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFQ+aff3JLZc/J+DtRl/8vK1MaNeyv0GdURCOBP89bquw/2/QBj
 aBHFo43MC3BpZpr/Demhml84NBGXS8TvYTqANnAMVj9/DnWNofACB37g3PS7EspwENB2TJXDPhH
 XWXaDdxgk7BKUk97S/mQjIQ0EMZzO5VYmvznaJkY/YPvRiNaTRNHYgApVIwnl1zipcO/GoChcyJ
 UxrKs9gA==
X-Gm-Gg: AZFdTZd77njQwOYvF03cE5lna2lIxyksMzN+w7scIyru2UpzGiR9ShymOhDB+TL21pf
 mzFlibc5vGvwjDt3S41t5BpjBpPpoqhl/RemDLVHJeVosl1jFsc4nsRAFh+2CbA9aH0kechbM71
 jaXcvSob1v25kdte9ivw7OHQ9pYj9MPx3EUyR83y2M9EwQIIBatTgROni5IO3yk5kDTFX/u0ebf
 yfkBBFZrPMWjB5aFO2+l3IV7X8jl8nzY6d63fPbcTHnu6LrX12S7Cd9rO02w7MV2z1Gp5lOX9Lv
 mgG5O56LJaJxT0WjoLZxTG00lry0Jr/sL6n+H6O54Q4oIuIBFzkNNXgl7C22sho3GOwkKIj/EOq
 l8BKW6VcMYS/o5R2UnSulXXrJapqqDer98abb0rv6cJD3wB5P3PM7UbbG3m8NMCqY4C2q5Z5qdv
 keosNxaJGNmVWakdHKwF2/YczuybSkPwBWXAun+me597qPbCEBrrJgLYdOt7ubElL5vHpJf5Gb6
 QWKhqzaHmMQo6IsiuElwrtI5nUwdvMwz8ovCEZ53LXUDep0lEilXRl7yn2XWM3r0rcsIOZjInUp
 AChJVKR8vhCv2r3I5hpfR80+IFLkQj46JprV5q6mq97w6Bvhhga135fwJUdDTV6UGleUlkg8n0g
 +yF9pu+SxvVUmz2vgraMuEv1ovk/yB5VnXtQU21Ar5nhQTwdSmC1/aJzRKbkRbu7Ab3EkzT2TRA
 HcJ2dDEWBjitanEytwikMNMNJqnZPB0qr35us/xig=
X-Received: by 2002:a05:6000:178e:b0:4ef:3825:c402 with SMTP id
 ffacd0b85a97d-4f00def1193mr3660557f8f.48.1797941269918; 
 Tue, 22 Dec 2026 04:07:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm2616641f8f.55.2026.12.22.04.07.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:07:49 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 12:07:48 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2180
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2180?usp=email>
X-Gerrit-Commit: ad8b17edc768df8c9598070afcb4972e2fac0de0
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 12:07:48 +0000
In-Reply-To: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0NDg5MjE5MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <648e3d18dc17f04301d80820476e970b5748eb2d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfyeq-000000008RN-39BN
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Free address lists
 by DNS cache ownership, not --preresolve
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
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1146066572755502609=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1146066572755502609==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NzwTmRsInww="; charset=UTF-8

--NzwTmRsInww=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Steffan Karger has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail )

Change=
 subject: Free address lists by DNS cache ownership, not --preresolve
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Co=
de-Review+1

(2 comments)

Patchset:

PS2: 
This is already better than my =
approach was, but maybe we can do even better=2E See my suggestion in resol=
ve=2Ec=2E

+1'ing, because I can also live with this approach=2E Let me kno=
w what you think=2E


File src/openvpn/resolve=2Ec:

https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2180/comment/551c649e_5f1bf123?usp=3Demail :
PS2, Line=
 538: }
All users of this helper combine it with a free, should we not inte=
grate then, something like:

```
void
free_addrinfo_unless_cached(const str=
uct cached_dns_entry *dns_cache, struct addrinfo **ai)
{
    if (*ai && !dn=
s_cache_owns(dns_cache, *ai))
    {
        freeaddrinfo(*ai);
    }
    *a=
i =3D NULL;
}
```



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2180?usp=3Demail
To unsubscribe, or for help writing mail filters, =
visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTy=
pe: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id:=
 I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Gerrit-Change-Number: 2180
Gerri=
t-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: S=
teffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Comment-Date: Tue, 22 Dec 2026 12:07:48 +0000
Gerrit-HasComments: Y=
es
Gerrit-Has-Labels: Yes

--NzwTmRsInww=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Steffan=
 Karger has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +1</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail=
">View Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"l=
ist-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"=
><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2180?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Th=
is is already better than my approach was, but maybe we can do even better=
=2E See my suggestion in resolve=2Ec=2E</p><p class=3D"blocks" style=3D"whi=
te-space: pre-wrap; word-wrap: break-word;">+1&#39;ing, because I can also =
live with this approach=2E Let me know what you think=2E</p></li></ul></li>=
<li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/resolve=2Ec:</p><u=
l style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: =
0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2180/comment/551c649e_5f1bf123?usp=3Demail">Patch =
Set #2, Line 538:</a> <code style=3D"font-family:monospace,monospace">}</co=
de></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break=
-word;">All users of this helper combine it with a free, should we not inte=
grate then, something like:</p><pre class=3D"blocks" style=3D"font-family: =
monospace,monospace; white-space: pre-wrap;">```<br>void<br>free_addrinfo_u=
nless_cached(const struct cached_dns_entry *dns_cache, struct addrinfo **ai=
)<br>{<br>    if (*ai &amp;&amp; !dns_cache_owns(dns_cache, *ai))<br>    {<=
br>        freeaddrinfo(*ai);<br>    }<br>    *ai =3D NULL;<br>}<br>```</pr=
e></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2180?usp=3Demail">change 2180</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500=
f4d291bbadc6 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2180=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=
=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 12=
:07:48 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </=
div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></h=
tml>
--NzwTmRsInww=--


--===============1146066572755502609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1146066572755502609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1146066572755502609==--

