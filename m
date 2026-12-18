Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF456606A68E
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dnAu/JUl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=f7KDlU5c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Jij77Zx0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GIuSp+aT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Quo3aDnM5vI2mJ0hcFKo1SgX0vlftI+On9F4dgqfZBk=; b=dnAu/JUlypHIPxbF5DuwNH9NXf
	Q+5JrsAIIR0LtNwAeaoOEwtVt9woRO46H1jWvIc/sZGbYDchR1GwG2J4sfSItjhe3S8GlKO3PwANe
	QqcxspG9c/R9uxsyULDXDdnD6G31TrvmncCTorx/f7tThe3k0rnhxi5E3GzqJq0/zeQ8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZLC-0000000071m-0gsW;
	Fri, 18 Dec 2026 14:53:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZLB-0000000071g-2ekD
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:53:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aHo8ILhfLyzsTSEghS7SXS6OCXQTDmrK+auVEaiowLI=; b=f7KDlU5cV2FbtMSqdQC81xxJo9
 1XmhaO61vLRoaAwOp1nTMvKkNxYhOfyJkH5WsuFLXHtPk3MOKh0wlXiUQ8TSiIa//GTRlaaSHrHV8
 k+mUcXsy9qLgxJfkeJEZxWwa8lk0/PBLhr7hPnfVtPKg7DJTw48aZxzHcnR5/XtB71+I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aHo8ILhfLyzsTSEghS7SXS6OCXQTDmrK+auVEaiowLI=; b=Jij77Zx0kt3ugoJ/TU1ynrKIMm
 KPCJHEpGGvPUUmjNabP401xdg9VbopCGHsz1hWiQAGv+9ez5VQpV+I3cHCXz5Yd6LAgyg2HHetNxT
 GR3FdQSCtHgOChD0Z7Z4rG3vAqgTZt9QxKrQ2T9zjdOhyUprRMzqFuNW44r7YXb65I2w=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZLA-000000006xF-3YuX for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:53:49 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso13427025e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 06:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797605622; x=1798210422; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aHo8ILhfLyzsTSEghS7SXS6OCXQTDmrK+auVEaiowLI=;
 b=GIuSp+aThfl0Bc5s7TrPAbYqi5EMCFUAEGQAnXA9APrdwfx/RSuwMTJKWMpaWogJG9
 1rhj086nA+Thc6ykQ++2YmFL/axvP0flekl+imqhK2l3sSqBsHwjFmDaCeY8yxEN02rT
 zs/iZgnn9U9POENtTcmkV2XpM1evNGAh+SVP4n+kqd0Q4YcrltslI/9xzx+YBwnTOypj
 XjWcuL8FpwJibjFr/iKOjNqL9sDl1EWp/QXSS5lQDSN/apMvHCBj4AouFuy5hkjuNsxj
 bu3SdnVF8RP8JICYDZpFR2hLztyy7vbn4NeiYAZHAXbOci0jGafxEiP5HCHc4fXK2viW
 Hicg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605622; x=1798210422;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=aHo8ILhfLyzsTSEghS7SXS6OCXQTDmrK+auVEaiowLI=;
 b=zLR9m1CpOuVpf6RxbD6Z46+4JDdS+OytiUuCftZ0eeom5Ep4AwexMTNYlMW21KwX5P
 oR/4c97FK8un6+wj6iPr1a0lR5qzhpWRASuPEmiDdl89Nz8Fd3Jcanut7jXhs8gWmokp
 UJrtjEZwRvdH0oSLeRuvkP5Eio8zkJAaelg5lPS14qOnQ66gqd6aoIeu9xZCg17cy3lu
 shR+uhTQVq7RqP6XHUS64xmivTRq8WELaGKElC1MR1JZ3f1f4fv5LCwHJgQjbc1DDgoh
 B8VO+rIGyBh0hlprV8m7fighGAxVsKfG7Sg8qYuoHUHI7/DmECJRYWJeI6+dvQy/+taB
 j6BQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFCEs5ucah6dyr8XNXe0hPoa1YwXJ+Y3nRIQT/hSYTt3MJDUxnJ1zkFpLAJrvrv3vipRWxWIkCDwE+Fnwqn@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFeIZgfHVCH2xoV4zd8+Xl5o6QtIcz6qYz/7O/2VcDvmhWrfwiQ
 UuH0TXML9MxWyO2D8K1xpICt0EpVPdWdStaIVsLv6Evpd+BIV9laLcXIsreYUM7R369cgehJXHA
 E/rqOvkH0AkaYacDAXNjsR0fiUkl02nK79NgyUPcUpiqOUWsS3p2UouYEkqaVdMhl8flR22btum
 Kgx1eZNQ==
X-Gm-Gg: AZFdTZcYiAvsWMAIkTb2SUxaC7cxIn12WX4Jd7Jl2IWw07dPm4+FYbcWYSe5UA06p8X
 V0jJCKQbW+rTx185yJkVPI1+2l9OhAfaq6AUBxeJl3H2vOhyVyBfBRrF5eW7xtggI/Rn3U0wpHu
 7r8mwWC+U7mtyN6ovCGfZ+JTBVEnSOSsaXkGXG2Ecaux7TeI+9bjcx70AL3q2TP/Hga74qQZaY1
 OG9nzwteXyOgFpOuGL7tAU4XeVizxm9A56NNm5BrdSphwRVb81/TwSRPVn6Ce7WhR5Zs+/3x6CW
 LCRcdppK+IKFHt7Z0L+D2ag1xJyBxDSRbHuXyjkWDvjcz0lrTCgxwOql3/mL2cru9xSyCDreHMN
 rG+AuYmw3iMLDxfcrAS+e0LFPy18SbEON/e0V1SsUiPvjkqTmC2YGjIJWSBHyy4tD6aDHBCuPyh
 5XmBeLJO6BGfhSyfdEq2vNtjyqBov75Jri2M4flcInG5adWuI2AQBFhWQjoibcPKIOs9GFi1uTh
 /31gpfw+5nTSYuwh4DfLFGrMrs0oGAlBh7Hpm5UQUuk+86sravnRDox6NguzeouF+CZwO0Q9w9Q
 LuGvtdy7y9H6eYHXSD7a8oKD30hdzYuTwS6oAwIYkivZzKPKQ5ftoJpAU4BcM+X45mYymy3sKAm
 EoRpv3bO8I5gYTEUtOv5HeeqU6QZNHr3+hS2/wwMZKz7HIFbz9Knwa9KbzTzGnagx0L3TMUYvHq
 GqB+cVDrKDXEyCOv+bjIoQzKZ6/P89eqWKHlD3Vg==
X-Received: by 2002:a05:600c:8b4c:b0:4bd:99b2:3629 with SMTP id
 5b1f17b1804b1-4bd9e114168mr106170265e9.20.1797605622156; 
 Fri, 18 Dec 2026 06:53:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda368faffsm75882055e9.0.2026.12.18.06.53.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:53:41 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 14:53:40 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45
X-Gerrit-Change-Number: 2095
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2095?usp=email>
X-Gerrit-Commit: 9707fff43c85bf40d16874f579348217883eabce
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 14:53:40 +0000
In-Reply-To: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
References: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNjQxNzcyMDAwLkllY2RmOGM3OWIyYTNhYWJmMjY0NzZjN2EzNmM0YjEzMmZjZWY5ZTQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6acd69b025b59cc375a23aa953354326e76c1d14-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeZLA-000000006xF-3YuX
Subject: [Openvpn-devel] [S] Change in openvpn[master]: init: simplify
 management_callback_send_cc_message()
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4268496316008105844=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4268496316008105844==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zvW91JL7e9g="; charset=UTF-8

--zvW91JL7e9g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=3Demail )

Change=
 subject: init: simplify management_callback_send_cc_message()
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review=
-1

(1 comment)

File src/openvpn/init=2Ec:

https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2095/comment/c36e0a55_5861fff7?usp=3Demail :
PS2, Line 307:   =
  if (buf_printf(&buf, "%s", command) && (!parameters || buf_printf(&buf, "=
,%s", parameters)))
I agree that this is technically correct, but I find "f=
unction calls with side effect in a nested boolean short-circuit evaluation=
" harder to understand than needed=2E

I do understand that we want to have=
 a clean `return true/false` here, and not leak memory, and that having mul=
tiple `buf_printf()` that could fail makes this tricky=2E

OTOH, with `PUSH=
_BUNDLE_SIZE` we could just ignore the whole `gc` and `alloc` thing and jus=
t push a `char cc_string[PUSH_BUNDLE_SIZE];` on the heap=2E=2E=2E and then =
early-return on `snprintf()` and `strlcat()` failures?



-- 
To view, visi=
t https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=3Demail
To unsubscrib=
e, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef=
9e45
Gerrit-Change-Number: 2095
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 18 Dec 20=
26 14:53:40 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--zvW91JL7e9g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 2:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=3Demail">=
View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/init=2Ec:</p>=
<ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding=
: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2095/comment/c36e0a55_5861fff7?usp=3Demail">Pa=
tch Set #2, Line 307:</a> <code style=3D"font-family:monospace,monospace"> =
   if (buf_printf(&amp;buf, &quot;%s&quot;, command) &amp;&amp; (!parameter=
s || buf_printf(&amp;buf, &quot;,%s&quot;, parameters)))</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I agree=
 that this is technically correct, but I find &quot;function calls with sid=
e effect in a nested boolean short-circuit evaluation&quot; harder to under=
stand than needed=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">I do understand that we want to have a clean `retu=
rn true/false` here, and not leak memory, and that having multiple `buf_pri=
ntf()` that could fail makes this tricky=2E</p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">OTOH, with `PUSH_BUNDLE_SIZ=
E` we could just ignore the whole `gc` and `alloc` thing and just push a `c=
har cc_string[PUSH_BUNDLE_SIZE];` on the heap=2E=2E=2E and then early-retur=
n on `snprintf()` and `strlcat()` failures?</p></li></ul></li></ul><p>To vi=
ew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=3D=
email">change 2095</a>=2E To unsubscribe, or for help writing mail filters,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">sett=
ings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"=
><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAct=
ion"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2095?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></d=
iv></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2095 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Comment-Date: Fri, 18 Dec 2026 14:53:40 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--zvW91JL7e9g=--


--===============4268496316008105844==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4268496316008105844==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4268496316008105844==--

