Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C817F606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 20:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cdmc0u3+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ahKrjErb;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ry6D4gT8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=d9cPoqt3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZCvcaE4LyiUMgQRYWZ2ZwE1zmTCWe2k55ZrmreTnG04=; b=cdmc0u3+pcLjjwJ3Iccwa9WTNG
	h5xwwjfdVkW60as/+m3ZlGLT9w/iatyR3/TIRCJI0N+Jdo6TvWIN6xMuQZ0N7cgoA7GBgY6Lm5lvR
	E/9rykPcialpIX8/gwQIbXhYGkPDTAdRjMkWOA7OYSR2IZI0BXoPe7NcTqe4kpp477/c=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhuPi-000000001tg-3vVJ;
	Sun, 27 Dec 2026 20:00:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhuPh-000000001tU-3CmR
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 20:00:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u7FUMRxvkrWg1sSVQafgjZV/5841DqvQWX59kR0AbBQ=; b=ahKrjErbF/c0bDEfwQTTETOIRe
 MwzH5hgiJVU7zl1sl/0DWljMirg7PjRNxmLX4wBWfJEVTDgUu02zGauE8tpBFp3r6rtrdXuyiVtdk
 1mdOs8wL/gIPlccqMsQEOTXPAlsfZurKdQIpR5MbeU5hIN6Xo/5ofLrj82NCBtRonoDQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u7FUMRxvkrWg1sSVQafgjZV/5841DqvQWX59kR0AbBQ=; b=Ry6D4gT839bgNUlBeCKRw477+j
 qRbK6aPGy7fZ8xyI93+g3ZONJZpofFR0UEWbbkqFEnzBRo7jHYF7wR2FoSmQMdAME7Q2Io2SDBFxW
 5pZM2uZYuFzZmMAhJ9paqrUX0Pog/i+z6rIbwSU8raKJ3J/mal3PoZwiBHxMmcWD5epg=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhuPf-000000003m6-21st for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 20:00:17 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4efee1d20d1so2286905f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 12:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798401609; x=1799006409; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=u7FUMRxvkrWg1sSVQafgjZV/5841DqvQWX59kR0AbBQ=;
 b=d9cPoqt3qxYCVytsnGi2mgwP6VQ21qPjk8GiHWnJcz1p7aibcjSZi4ap9UCe96cRp+
 ZEJeTWvnjHoYDlZK36Ue/Ejw1KEgbCVpyWJBuFFh5pedGhTJ40Bg33na7TIFTB49UfNu
 CHkTNfkGhXkLCQ90PzFu/g4luMI25b+TU6OtOEo+g5aSlIHIV7OYYlsGD+TJD3iR7sDf
 hxQPOlJ1P6CWZRCnbgnTg4DLVKESFVoZRnrcpxengMYOK9zhnbf5GIc0rZ1/lT8wdnIX
 Ka0ojQ5Rbpf2hMBmQF6L5w/cGI6Y7A/SYkSG9+M65Octsjj+du4+7hnnmf/N/H0rvHuE
 a7Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798401609; x=1799006409;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=u7FUMRxvkrWg1sSVQafgjZV/5841DqvQWX59kR0AbBQ=;
 b=sutUkuKntLlt83xrfkNRmtW0JwXJNEtvs+Etb4uoHBFvsQFoOgZox+6cUMhWex/4XS
 wm6rOScRQ3S44vGSSRGRPyL6o/XZCfFrO+2PVrZ7nMWtF0hnLuBrnRMjv3Hi1BxqRhh0
 RuuCsDQNZkEn4Zlcz0ZARV9S44/bghJEf77g2OJ1lb8iEkGZyBE1KYIQjqIHKj4lkegr
 0z10PztjRAhsowRY8XrugmNdB0I8NcLVgIG9JZ8xztPVXZct1gjjROVcvekA+DExvmS5
 AcZl/87Cs9Jzl5ALnA4HH01ZehTpvPQ68VI6VCy9yEKoSYsUjdgymF1pVaV2sS7g+6Rx
 nyCA==
X-Forwarded-Encrypted: i=1;
 AL+hErEbMbt3Oaalb4doBHIrQwkELprZAVUy3qIOn3pBb+ydW4q0IcXRxfdA9N1NuvQ4frEQu6BNU0eAUXrAeIV9@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH0FCNVi2WqLgvjZuSE3KslkfFeCtIVtu43/0YjFJ7Lp+qVxYMf
 5VogVY1jV1572+PPjZDp6qioAfCb3E7bv8BFjJeqH6HEpVQFP1xa58XjAZYG/0y0sXur/tCO4+P
 oBJoqpNKj/v62sziFwInTPMsTYftIavlokiQLM+hUxpwhz5q7SHZnb6mfTlI4LNyrlmFKkuzCz8
 FYN9906Q==
X-Gm-Gg: AZFdTZexv8k2IT8wRt1Ra3rSbpynvLAiY0WHUq3URWXj0+iY2mDx9ueF42OzuvP5GOz
 xXTfa+TflZ+1tlwkNudaTVNWN+QNtwOlS1YjBT3fOc9duATnvaLbEFaKlTXf+075GbBSyzIn5oP
 zdL8ZgOYVmpE65kgnOM//YuW51K2ARCzja7G5ot9j10CTVAS7ef7KL79JuC2/haENpwFNj98fqV
 lSxyqGqcTG4P7aMrPITZ8Xggl+KwoD1oLib67UC/PGEffs8ZRet5yFG0gC2B/PU3sIJy5nok8NS
 hjoAflLLFbpVl44l5905QZAhkMsRDPuwrtNRMQQxhn2B58yXC/07a9wOL3HP01LOrTExGeQnmSt
 3gxwocjhY/Xu8bqVSgvyXvvJW1VWS584+FUuvPsnpZ5m+XMIv8Vq0ZzrzhWOvrDWnIiCi2NAdc3
 bXd8as2a+jfcTOPBrFdKKo1wiySMd8XIDAgZJUX73zcYSl0Goylp4hlPszBZBd/Ar1CT3a8nviJ
 k0S5ZyOpENDb8rTY90MLKwgg6e+vyKKquJi66tXHOBVwVT8zRo7i/lK2tH+9abQGABMsL7uWaky
 OpeAmNUImU3/rTyDDRj3QhVh4X0AuVBjR96mru/C7cY9zZKLVxMn8J1QIeRd4NbQ13tAqCYe7gY
 /9iAFa3gM18obODPyJFQBRnNleBl08WwPJ35AIwUgUkLrPlFC+BhX6HvCQ73KktL0PxSmSYnJzi
 2U5rsiJk58jMcob3CcmkO0vh0c3Edl0PKjNGeqaw==
X-Received: by 2002:a05:6000:2282:b0:4f1:5b9e:926d with SMTP id
 ffacd0b85a97d-4f16a2e833emr2283625f8f.44.1798401608339; 
 Sun, 27 Dec 2026 12:00:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1420635cfsm28995583f8f.29.2026.12.27.12.00.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 12:00:07 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 20:00:07 +0000
To: Marek Zarychta <zarychtam@plan-b.pwste.edu.pl>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 8920d674592d9b404c56a8f2c6487814dde0d1b6
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 20:00:07 +0000
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <18dc61bd8e557397cb931732fcbf6e66994343eb-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhuPf-000000003m6-21st
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 zarychtam@plan-b.pwste.edu.pl, openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4657380543070196587=="
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4657380543070196587==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sF4gSdRlI6Y="; charset=UTF-8

--sF4gSdRlI6Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marek Zarychta=2E

Gert=
 Doering has posted comments on this change by Marek Zarychta=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail )

Change subject: Add =
--ifconfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Patch Set 6:

(1 comment)

File doc/man-sections/vpn-network-op=
tions=2Erst:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474/comment/93bb1=
93d_42dcf2ae?usp=3Demail :
PS4, Line 311:   FIB (0), regardless of the FIB =
OpenVPN runs in=2E
> Thank you for pointing the problem out=2E [=E2=80=A6]
=
"will be left to the OS" is perfect, much better than my version - I was tr=
ying to get that message across without writing 3 lines, but couldn't =F0=
=9F=99=82



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2474?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comm=
ent
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I28d8c4=
3c6c343df6778236e7285826f033f103c2
Gerrit-Change-Number: 2474
Gerrit-PatchS=
et: 6
Gerrit-Owner: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: G=
ert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Marek Zarychta <zary=
chtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-CC: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-Attention: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=
=2Epl>
Gerrit-Comment-Date: Sun, 27 Dec 2026 20:00:07 +0000
Gerrit-HasComme=
nts: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
Comment-In-Reply-To: Marek Zarychta <zarychtam@plan-b=2Epws=
te=2Eedu=2Epl>

--sF4gSdRlI6Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marek Zarychta=2E </p>
<p>Gert Doering =
has posted comments on this change by Marek Zarychta=2E</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a><=
/p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>File doc/man-sections/vpn-network-options=2E=
rst:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0;=
 padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474/comment/93bb193d_42dcf2ae?usp=3Dema=
il">Patch Set #4, Line 311:</a> <code style=3D"font-family:monospace,monosp=
ace">  FIB (0), regardless of the FIB OpenVPN runs in=2E</code></p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">Thank you for pointing the problem out=2E [=E2=80=A6]</blockquote></p><=
p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">=
&quot;will be left to the OS&quot; is perfect, much better than my version =
- I was trying to get that message across without writing 3 lines, but coul=
dn&#39;t =F0=9F=99=82</p></li></ul></li></ul><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">change 2474</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I28d8c=
43c6c343df6778236e7285826f033f103c2 </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2474 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 6 </div>
<div style=3D"display:none"> Gerrit-Owner: Marek Zarychta &lt;za=
rychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Marek Zary=
chta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2E=
net&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe =
&lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </=
div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 27 Dec 2026 20:=
00:07 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </d=
iv>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D=
"display:none"> Comment-In-Reply-To: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To: Marek Zaryc=
hta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>

</body></html>
--sF4gSdRlI6Y=--


--===============4657380543070196587==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4657380543070196587==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4657380543070196587==--

