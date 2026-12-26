Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FD6606A334
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=URKj81A6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=crB8dk3Z;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DB9m72CN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Qb2Uogmb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1jr785teKrPNigJ7QE9K2+OOZx3D/7kr29EF15ayQ0Y=; b=URKj81A68I5krlZPSpxGj0lbAw
	TqElSPeE2NABwzFNqrFQNs2hX0yF8ey1F4Ug0hozcb91MsY4xGY+9/Qnm6fUIuIuQdsU03dyDT1ZN
	7EHTyz1DK8M4WEQ6J7LwphYph0YNUbdp8O2zbGe3fcZ/lpeMQDvJWq3hf3L7RN8dq6BQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhX6K-000000001MN-3JMp;
	Sat, 26 Dec 2026 19:06:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhX6J-000000001M9-1Jmh
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 19:06:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uymcYcEwlM3+1z5kCb+Yyyyu8hsLFPTTTcnyvqHhn38=; b=crB8dk3ZdbDUWpgBPpjLSRbzXK
 h9u2k6THapytInu5ASCB0E7HIJbG5+A6ZpTSnrCJcUx0Q1hS60G4Fkc75Jxvg02VSbVX0KEzLdJj0
 dEwCTx+1u8GvqvNVQAdBVxJz2eAvLEGBVwqJZAwxL0Og1UFohnlNFb9MUo0O/rG1XqTE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uymcYcEwlM3+1z5kCb+Yyyyu8hsLFPTTTcnyvqHhn38=; b=DB9m72CNzqNePoLO3HJNARW8N0
 0RXzolF0XDcO7+Hbzow+wBgtD62zDDvZCnIk1t/6Ttjt+fdHSLzvlhzPs4WxSuuw4Sp/NzHuYWFWg
 1ddgracuxLYi+WocOLnrAfRQmi7lh+HSdeQGMei/1nvxHujQjXdDQ0nU9zJWRbYNQjmw=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhX6H-000000006bh-46Uu for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 19:06:43 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so38283365e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 11:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798311995; x=1798916795; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uymcYcEwlM3+1z5kCb+Yyyyu8hsLFPTTTcnyvqHhn38=;
 b=Qb2UogmbajUiGdQfFH2m1RAY7Fpm2xxqEHqIpsAJ55ZvsaWaVz/Vv/0dBDBwSIH7Dj
 G9qQs0fV13tyzHfZsFHzP5nSEB0NpgdieMCrFE+dntbKz5rIllh61PlEXLHeveB1KrPa
 EkK4qoB3+DruZYOgQg1fyV5j8fvVdvRc6uzplOE70+FHoP5aQtix9TIk/sWuEP4uAnmG
 V+yI11yQS2snB2fiQ9K96p87mSRPJ6rTB1Pn+i3kAIlEuo6RkTnGF9dIwuk6fg7aPgB6
 YgKQ5diFeY4kL11w0pUr7xk4Xb3nKnw9dhdpFP/Em7dGPzrzKiLHPJohCrpAWyXI9eb6
 tKQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798311995; x=1798916795;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uymcYcEwlM3+1z5kCb+Yyyyu8hsLFPTTTcnyvqHhn38=;
 b=USJQMKh8dDNI5AAO6CCz0a1U2js0L3/9USa9lUhlnyMvVhvRJV+k22+vXj7gA4kxhH
 5uT2SEOIoWOnCjIUQc3hmWZ3Ho2YHgFSQtRjFT3XruGkK0EqrPU0xCfBFkR2tiwIiVfO
 u7jLwiIqYhX1iUyOB7h6EkTzxETd0NBIiLc4Y1AZpVGXQFJ99IDOE6m57IA374J6uMEb
 rUufI8O2qh+fqhRbEo11/OafxJm+FNukwZRqOJl1+TRQyqlr+4E1lKxiYJ3bOH81PGye
 ihXVG4EgFefbdwRAPllzi3oG2xoRYWyJfoY8HNZVSylCocNBZaVUJUns+S/g0Up4iXXA
 i34w==
X-Forwarded-Encrypted: i=1;
 AL+hErExoBksG9TySUZy/udUFnaj2qY8T8yAYHp593zf6bsuF5zdCpxWbO9ket4mtHZfP3mPkwZ875s6KFGUa2ws@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFGor6iAi4/iqdnhwaDkXqajiYfzNZ1YyKK6DnVf/QCuehcPKkt
 KQbRO+7y3C+FJD9+HT+FiRB618KN/52rHCJERJHC4CRWE/2yJ03q34y2ByChQGIYUUZeWzsYu/4
 6BX5gt3nsjdxUB8GyjLPSNIVmWplJL/XERijAZexhgeYCoDaSdO4Vrl0Qn7QqRYlVQZ6E0/WYjK
 Kw910YsA==
X-Gm-Gg: AZFdTZe5xL9lnw5sOwDSXdi+hJLFEksZQoWPiEDX7rve9ptksiXDVYQQKq9DMiYMNCB
 YSGVgzcnpASNjJ5uySYMkze7QT3at7/D2O3B/hWjYQdhEdgny8+EKxjLS7B2c+KCXVjpzCHZgwR
 /QcJKpdUrgfA8AtDXHm9/zZSsqj1sK8YFDkeUrNq2nFBCgjmVJQ7SU6WhUtzx4QZa1ykZA2ABh2
 /O6TLGs0PteRkG5JXrLbzh9DYX+npjzM//+IzRkNxQQBoOpKX3WS0hSHSrh+4VnJczzxa3aDpvO
 h0m1kfYaqiPATuuUAUY0QR0BVcmmimjTBwmqB+0qb13Bvkwwz3OeY2GJSTcEd0NuO24efQAq5na
 EBBWVDjMR5qixeO6gmiFg+I5T9gxiTukvLrZu852J8UpU2+Qh0O0ZyqY0WTmOdPl1+sXP+DIdVD
 ji+eDyYKZSEWB3wgWeku2oPD5CKorXZl/NjLVZZ8WL13cc9ajLu0I9w9IFU4XjPzobgveSToyK+
 0Qm2t5qPmyUFGHcz5dg3It3sbkh5OOQraW03gKmhC6Sswe49nK2JntvVX7HMLs+SHsr2CYdBSEz
 dUbszc1ZpkKjt5GSBh1qslZ/XRyLUuBbsJGabRVtE+LWPpDcYRtr73nRN2spb6CN4hE+1f03+7i
 izuF+s0rHy+mCrxvwN0QbyCDrkqBOdtL25OM2wNvXv5y2h5uDoWok7/CDeSPvd5SlV5Sjy3EkO9
 ZDzvd9On+0ei7yipLLSc3bMhcWE86UpK+uJKEvdw==
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id
 5b1f17b1804b1-4bdcf8b94ecmr261584465e9.5.1798311995229; 
 Sat, 26 Dec 2026 11:06:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm294990235e9.10.2026.12.26.11.06.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:06:34 -0800 (PST)
X-Google-Original-From: "Selva Nair (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 19:06:34 +0000
To: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava?= <camilomendoza.dev@outlook.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
X-Gerrit-Change-Number: 2493
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2493?usp=email>
X-Gerrit-Commit: f3648a66788bf69ad16beb38b11b434939f9d3a1
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 19:06:34 +0000
In-Reply-To: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
References: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQzMDAwLklhYTRkODNkZTBhMThhODcxYzE4OGZkNzE3ZGRiODgyNWY4ZmRkMTE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6ed8299bce029b97b3d3fc15fe51f381c8068b22-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhX6H-000000006bh-46Uu
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: init: do not
 overflow the remote index with "remote SKIP n"
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Selva Nair \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: selva.nair@gmail.com, arne-openvpn@rfc2549.org,
 camilomendoza.dev@outlook.com, openvpn-devel@lists.sourceforge.net
Cc: "Selva Nair \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4229581015210301403=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4229581015210301403==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4JFO9S1h+BU="; charset=UTF-8

--4JFO9S1h+BU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Camilo Andr=C3=A9s Mend=
oza Pava=2E

Selva Nair has posted comments on this change by Camilo Andr=
=C3=A9s Mendoza Pava=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?u=
sp=3Demail )

Change subject: init: do not overflow the remote index with "=
remote SKIP n"
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=



Patch Set 2: Code-Review-1

(1 comment)

File src/openvpn/init=2Ec:

htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493/comment/e848fe18_878d60fc?usp=
=3Demail :
PS2, Line 560:                     advance_count =3D min_int(c->=
options=2Ece_advance_count, INT_MAX - l->len);
While the bug looks real, th=
e fix could be better=2E Either we reject such invalid SKIP values and retu=
rn an error to the management client, or interpret it in a reasonable way=
=2E As we essentially treat large SKIPs to mean modulo l->len, keeping that=
 logic would be better?
Like: leave this unchanged, but change the logic be=
low to  

    int64_t next =3D (int64_t)l->current + advance_count;
    if =
(next >=3D l->len)
    {
        if (++n_cycles >=3D 2)
        {
         =
   msg(M_FATAL, "No usable connection profiles are present");
        }
   =
 }
    l->current =3D (int)(next % l->len);



-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
Gerrit=
-Change-Number: 2493
Gerrit-PatchSet: 2
Gerrit-Owner: Camilo Andr=C3=A9s Me=
ndoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Selva Nair <selva=2Enair@gm=
ail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>
Gerrit-Attention: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@o=
utlook=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Comment-Date: Sat, 26 Dec 2026 19:06:34 +0000
Gerrit-HasComments: Yes=

Gerrit-Has-Labels: Yes

--4JFO9S1h+BU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Camilo Andr=C3=A9s Mendoza Pava=2E </p>=

<p>Selva Nair has posted comments on this change by Camilo Andr=C3=A9s Men=
doza Pava=2E</p><p>Patch set 2:<span style=3D"border-radius: 3px; display: =
inline-block; margin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-=
Review -1</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2493?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-s=
tyle: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/o=
penvpn/init=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493/comment/e848fe18_878d=
60fc?usp=3Demail">Patch Set #2, Line 560:</a> <code style=3D"font-family:mo=
nospace,monospace">                    advance_count =3D min_int(c-&gt;opti=
ons=2Ece_advance_count, INT_MAX - l-&gt;len);</code></p><p class=3D"blocks"=
 style=3D"white-space: pre-wrap; word-wrap: break-word;">While the bug look=
s real, the fix could be better=2E Either we reject such invalid SKIP value=
s and return an error to the management client, or interpret it in a reason=
able way=2E As we essentially treat large SKIPs to mean modulo l-&gt;len, k=
eeping that logic would be better?<br>Like: leave this unchanged, but chang=
e the logic below to  </p><pre class=3D"blocks" style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;">    int64_t next =3D (int64_t)l-&gt=
;current + advance_count;<br>    if (next &gt;=3D l-&gt;len)<br>    {<br>  =
      if (++n_cycles &gt;=3D 2)<br>        {<br>            msg(M_FATAL, &q=
uot;No usable connection profiles are present&quot;);<br>        }<br>    }=
<br>    l-&gt;current =3D (int)(next % l-&gt;len);</pre></li></ul></li></ul=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
93?usp=3Demail">change 2493</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2493?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: commen=
t </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119 </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2493 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Cami=
lo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div=
>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-open=
vpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Da=
te: Sat, 26 Dec 2026 19:06:34 +0000 </div>
<div style=3D"display:none"> Ger=
rit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels:=
 Yes </div>

</body></html>
--4JFO9S1h+BU=--


--===============4229581015210301403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4229581015210301403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4229581015210301403==--

