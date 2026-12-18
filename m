Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B272606A32E
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cyqzKonM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZOB8hZu0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YtvQ6Xic;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LvR+firE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ctduip29sjNxLQTZ65rKwtz7IWbBQK9AK5oy64KuUEc=; b=cyqzKonMBS33XzSxeuBOdhJyM5
	NLM1Oac7HmjO+M/Q49y8/DgV0wzhy5fOQkviERXWh7PWl4x3YAqMykMqye9pqxSYBY0P0Fl7HCA66
	yRjx+joi7rNoCaLyAfQhUODzzyUPYczGQAF9wy27wnDgdN3fyJDQAtW4uR2TX0Vph8eg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeYDd-000000006Bk-2p38;
	Fri, 18 Dec 2026 13:41:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeYDc-000000006Bb-2tJx
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:41:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XMTptzMiWudMdY+xmIgQcn/KSETdrvH2ZAGvkksm33I=; b=ZOB8hZu0+VYEXKlqtH32EuODIL
 42lPMIQ1u8ak6DQFFZQxK+EOkXGjuwxvyNuIQBzK5NxxTej4IXPvvY/6zR3wuCF/mnyKz78UEQR04
 jM5vU/OZRYXWxoezAgX7vbSUa8kE9FRhvCGXjxRoBzuFi+5Xj6wnWzrQI3mqQkryG7QY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XMTptzMiWudMdY+xmIgQcn/KSETdrvH2ZAGvkksm33I=; b=YtvQ6Xic5n9ly4g1UvG0kPe46F
 CDAaWhYPPVAWx1RAbJxtNt5w4jNFCri9eslaSvU22nPKEThVRoWH0nm8dcT6kkx+e/+XIpaHLoOj1
 uLBZYEOON0DbZcB/ePCXUXr+JYXa2ton/DMfp2tphPLXG34GmqXxqcQ5DacEJmVxVIz0=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeYDb-0000000076d-1brb for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:41:56 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso5800545e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 05:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797601309; x=1798206109; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XMTptzMiWudMdY+xmIgQcn/KSETdrvH2ZAGvkksm33I=;
 b=LvR+firE7gblfUAK03KHQp4VMWoIDgQtZTVKSz26SPpWgKnh5+CwXPxFI9ZUaVeJjz
 UwvLEboXxEZFjC00qSQVpAadJxGbsqt89XqfKlGj8Og3BqyPLIMt0uA/yEiCW6Bl9/iM
 jWA/ZrOUwbruvqyR/BlZcOUikijoOC6YdjEbDjgYecpovtp9MxqHHHhQAxX4Kx1HfE1r
 iBE6rJ1UcD+JTrjlhgSizYdP2rojwigGFyvTt3y0/kKFah5OrCqrtnF2NL5lOvl7/njN
 +3JjLDgdT1ivro3cqp9yJICcPpLthdLvLVtb7VMMslu6j+lZkc28yvdTbZrlbhKBavnG
 q5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601309; x=1798206109;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XMTptzMiWudMdY+xmIgQcn/KSETdrvH2ZAGvkksm33I=;
 b=v/vz0qoGwn2bSFKivSc9F5VW9oKbzAiG5zSYrYt/oMbuX7EeLSMBXii9jtU1xAj+vQ
 x7evbO4rZ8xGmk4owo+R5TFs7ZMnrD8juVKYdlyFsvpNpMiyA5kfs2KAN73Ok/4Aafd9
 RdNJTYx9SadmTf7VIajP8t9US8hmTSqPUgqKHkH19Kmd331qNAjblmqIzGzc8Oe6BiUc
 3Gxw9DHZjQPmCCKQJlJoJnrNqtPI5Nav/j40bhgjYl0MWu0q4m9rVaAlc7GFbUsa/7/c
 4KChTK2nO9TpDjovJtkj2Ps3L44xhBmlIyj9lDVe9N7GxQNuFj/LRIU0I0wQ3J4XIyIO
 5T8A==
X-Forwarded-Encrypted: i=1;
 AL+hErHJwg5IzVKXhg3OMBp3kfnTZ+fyAw1q3FbZLK8phhjqVYBOfEsIf4PtFLHvN3DlLMBC86woBMbTjW1W+iQe@lists.sourceforge.net
X-Gm-Message-State: AB4q+uETjc3wsFCnMvxIwuTX7gmzFdawjWop7Aw4T82kv7uZ8UGiuLKN
 /HcB2gITuLpfO+RpiLrrX5whVL7rquWKEz7qRIgSklrRiFFfPmB+K06up6wjOW9Rd9TCjpXF4vr
 3lqhUaZmhpUVX62HUIqPzwHa1QEUCqkj0opMLOuvtTtJTLFpKOHKjEpKd+y6+V2u2zD22
X-Gm-Gg: AZFdTZeYzZRQn8P1Hb7XZx2giSBg0NbGtBGCrn5LH66cAdyojfoZDKUlN3FHZqP9qxp
 72TOIFSZNxh/0Vqwc+ZvJI/ZUse5GNOKGFW4eWY/M+V609XefV44NcyVEMq6hXhO2YAaL2Ncf7U
 ypuzwPi8pd9ZcDTjQbN0ReJjy3V7oquKp6mgnP9+vdfpKJuyA48GDuhHPsgdQNZndVss0izSHSz
 8VTwXtSh14tT4NJ/k3R2Dr4smGu9EMd++xBFqUP07xcv9qkVRN56bwjyETzjKMb8z2v00XCmTR+
 mdNd5sHVEOVFP4oQH+ZaQUDaJgJ2nQNdEXoI8zbAjeoUsGC1JAznA235lg6iCUEOvjAflRgdwqK
 0blIGjilpzn2HWFNw/s8+RdsuFh2WaSfBphvug7FGxzgWXuWCykCxaTa0mpdQhO8KOc77QcNd3E
 Yjct8nhWytYxCVJsB1BJZi0A18BSNOeHp26grBykgTUdBRyRpxfHQ3uPXXhMeO2eGY6huX8pC17
 ysAdTXkYSwpbo83eu95VId8mYy74uwChNmcBlr1RI4Ekj5oF+B4RM4WKaFd5Jb8C+eW5pNqekAC
 aysZtruu02EcgEw5Czh5qHj3l1KFfzTMx9+aiNVev/SUXptikt/uDbQiHPdnDxIWWtVLgeBe8CU
 MdN7aSPftVsmnTwNm/L1kxVGAjqU3synumyGoqX1A9BmStXTfOH8JlLfnrRxcKs0gTWOPyX9s57
 7nIhmH60aQLS8UIbvly1zd8Bb6ktpeVm/VpdRRgA==
X-Received: by 2002:a05:600c:4c17:b0:4bd:8d60:42e0 with SMTP id
 5b1f17b1804b1-4bd9900e904mr93725865e9.11.1797601308500; 
 Fri, 18 Dec 2026 05:41:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3280b0sm21685456f8f.39.2026.12.18.05.41.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:41:48 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 13:41:47 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
X-Gerrit-Change-Number: 2373
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2373?usp=email>
X-Gerrit-Commit: 1df5e2a50dc1386ec2397e099a5e4ae678cad2fb
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 13:41:47 +0000
In-Reply-To: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
References: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDM5NTA3MDAwLkk3M2RjNTJkY2MxMTk2YjU3ZDY3MmZmMjMwMzM4MGY1ZWM5MjE1YTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d5a51af1cace096f7a61619e55e5428f9bb5365d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeYDb-0000000076d-1brb
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: read
 the whole SearchList in HasValidSearchList()
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net,
 gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3725128651817026932=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3725128651817026932==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vGa3sNnQZZg="; charset=UTF-8

--vGa3sNnQZZg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Heiko Hund, R=C4=83zvan=
 Cojocaru=2E

Frank Lichtenheld has posted comments on this change by R=C4=
=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=
=3Demail )

Change subject: openvpnserv: read the whole SearchList in HasVa=
lidSearchList()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 3: -Code-Review

(1 comment)

File src/openvpnserv/interact=
ive=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373/comment/0347f154_=
9b41b8ac?usp=3Demail :
PS3, Line 1306:             if (isalnum((unsigned ch=
ar)data[i]) || data[i] =3D=3D '-' || data[i] =3D=3D '=2E')
> Yes, but the v=
alue must be `EOF` or representable as `unsigned char`, otherwise behaviour=
 is undefin [=E2=80=A6]
Acknowledged



-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
Gerrit-Chan=
ge-Number: 2373
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Revi=
ewer: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-CC: Gert Doering <ge=
rt@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
=
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 1=
8 Dec 2026 13:41:47 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes
Co=
mment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Comment-In-=
Reply-To: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--vGa3sNnQZZg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Heiko Hund, R=C4=83zvan Cojocaru=2E </p=
>
<p>Frank Lichtenheld has posted comments on this change by R=C4=83zvan Co=
jocaru=2E</p><p>Patch set 3:<span style=3D"border-radius: 3px; display: inl=
ine-block; margin: 0 2px; padding: 4px;background-color: #ddd;">-Code-Revie=
w</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?u=
sp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: no=
ne; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpnse=
rv/interactive=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li styl=
e=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373/comment/0347f154_9b4=
1b8ac?usp=3Demail">Patch Set #3, Line 1306:</a> <code style=3D"font-family:=
monospace,monospace">            if (isalnum((unsigned char)data[i]) || dat=
a[i] =3D=3D &#39;-&#39; || data[i] =3D=3D &#39;=2E&#39;)</code></p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">Yes, but the value must be `EOF` or representable as `unsigned char`, o=
therwise behaviour is undefin [=E2=80=A6]</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Acknowledged</p>=
</li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2373?usp=3Demail">change 2373</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: I73dc52dcc1196b57d672ff230338=
0f5ec9215a43 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2373=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=
=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Heiko Hund &lt;heiko@ist=2Eeigen=
tlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Gert Doering=
 &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit=
-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<=
div style=3D"display:none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eei=
gentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri, 18 Dec 2026=
 13:41:47 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes=
 </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>
<div sty=
le=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body></html>
--vGa3sNnQZZg=--


--===============3725128651817026932==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3725128651817026932==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3725128651817026932==--

