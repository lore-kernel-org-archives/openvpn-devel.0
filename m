Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55EA606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 09:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eqjdfVxt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AIMleLTu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lkW+Ilny;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=U13g67pO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KMvmBCLZWDpx/+r2X2BDRDQWAhgby06yCjNOIOBohmE=; b=eqjdfVxtBmo6vzT5AY1SzhwFAU
	m6sjFe/+OFwO4yHCD72ym74g6ISTsExuw9shRW6yo/a2swHSMt2iUYJU2WysZv8WEpPynOH4uAcWg
	S5506ZZEyGCoz/jYlMZMgu7MHIhxiu2Df+FAbHH7x7lqGaHB3SCBvUkqaMc65+lvRPeA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeqj2-000000008Ll-0VnY;
	Sat, 19 Dec 2026 09:27:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeqj0-000000008LO-2BAD
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 09:27:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f11iVjn8hQ4htg/+J9XfAVqluxab3lRt2BKHtOoVERE=; b=AIMleLTuL5EC9d6WrpOMjAAWnE
 Sz3i17JokJPIqwpG7uai4utwLa44/tPZdCST2wv/VZHV7RcFwJcaXnzeGie4kAgpcDnRYFFMz5E5F
 RfpfodyDcacFinlLR7LvEU8fLjByIbq7GzggEA5l+v9LSZlMyx0htQsAflsZi2cFjg7c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f11iVjn8hQ4htg/+J9XfAVqluxab3lRt2BKHtOoVERE=; b=lkW+IlnyhhP531Rw6H4Sxmk+gU
 TfGg71I0uj3vBJfRHV3jbk3m5o3WqnIEmDwsFJsukDFVY0MK33Y31LsJGx30KKdHu6aEP5HrAcJGT
 +Uke4fQiOU6T+R6sspcWMhzOAtivYOd10zq7r/INe0NkD90EvPpM9XoKg8i/UIumDCuw=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeqiz-000000006Ye-33l6 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 09:27:34 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd8494aa62so23633175e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 01:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797672447; x=1798277247; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=f11iVjn8hQ4htg/+J9XfAVqluxab3lRt2BKHtOoVERE=;
 b=U13g67pODXZaG9Ie6xRp7TgkCPw0Uh+FiQGrEnayT5pRLiQg+h/UveMYwiTOUpaLsZ
 YkZEy0kh4svXLYhhA2/Q5DHa+9nsCLwLjhpbD84l4DbF29DHIfckOumT9RgNUcvp+PGe
 2yieRcQABoD+rtygh7I+i8Y9+fuewGrkMRziDLEx7dsIUGC+K5PW1NSx1RZi+B6k1ZaM
 kEziqVcMlz3P118fH4MBGIAtKDpqp1j249nCTHsyklwcIGqKRd9M5EzSdiilsRt1hGK6
 IZy9FcHzIa+tFwxKDaTAxWz5oh63FGOJsN66pgopaddMiq6WZMdBG/fPg/xk8qcyFB/S
 QYXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797672447; x=1798277247;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=f11iVjn8hQ4htg/+J9XfAVqluxab3lRt2BKHtOoVERE=;
 b=WkNe84Rqx+t/jTZsIii9SsCyuxYSDz5SEbfcRwAKrUrZ6rOtid1ljX+06xbP8bXJNO
 TNFl3HrziqACHKIZIx1DnYwRnxVGbac6bfeY4bJpd/QN9Y+xB6B+f+upkIU2p6uQmZMy
 WuVJPwXB871bJp56hQ55wNJuF7yTSgHJrrUrIqDNYLKfrrz3RDD2pHjFMs0GGhkR5vQC
 J890SMUhR5ac5uY4EJ2W+mvz75hT1GXwdNE45OAmrcQU2O0/XHsOd8SkCZ47ZrzYKpJR
 JbFJ9FuUhnKKmDgO+9IeImT/rjmzqaQabLxw0fjHvzLBWfEQwhi+xbeb1Y4Zk1NenXup
 N7WQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG9KhX5Zu038w+Hszalki7SwoRkoZTPqz73jdq+Utx05o50iUqUMn78bUpIr6hn/KQ9egFYCtVrXPNb9oX/@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG9lilrvhNfNGn1X7A+VT3evW4wcyGYSPx8Zx6xdTqgydca7Oz7
 VqXKfaukL/hoLx5qvO5qAp3TIQ/+uRKJtLOareFkq7dAu8hwsJSGw94RCV9DIhqmzddpjggpYTs
 k/ld+2C3kTwihP9GUCUbI6k4ALxvsXPQD2Z5rUPkRX3vK9uiRMaWsTFqsegwbwYWHyc4FyXO/W2
 QRm2aWcA==
X-Gm-Gg: AZFdTZc890EmbNzV1oqyQXUm+j+GvO/9MjfX+KX1Jks9qRKTwQPgxVjOXqJL3r24CWv
 k2RKLAo2wtClnxv3o2B7GLEVBdu9D+qG2L31M1Gd8HFeuUqlNMN5EeGxcxpehfzzV3iJKZFNksc
 8H20HqpB7uPLMk/2uQI+2WY7uX4ZgJXwaq+nqSLVA3QoxxO14RD61Arrl6pG44VayTxA8oF7h1j
 Ai9QanLmi7HqBp9IQfeetaVuow12qVuJx5IoJ5PIadJrX7YBBGdF5Ub/dIMeTHZ0Bjl8EEUIiIb
 ba0VqbsiNNlDs6jzj90z5HIvHG7US5QFCDb9lHQ7wxrteSB+PrfBJiK+MEwM6QC4tHrnPPayN1W
 W2NJL6P6loPP111w9hvWhffAz0cP51GnmVATdeUPOkNHR0BdyeMgGS4cYNfVus5kCIZfWCgafYi
 mVWGHAeI5sdW+ylWdBo8S1TjfFlq9Hj19Rl77Nny13zlfCRcdOKGr8DP+2h5Ldw5hXetXX/gW8q
 L90HCXEMKP6DqXbJpNKkWHLiCv1yztoZ960GYGoAhQZjVpnUdvxOo51s66UabrP5Iy1TA/67+Ar
 Cp8+UjuZaKr+v7JJIuf2RxzWioXlkZtOJIaemQHSj7F42wva6tjZwmqR4igmnF3CAvSxsvX+A4F
 HKlEijDd2BAoZGffCA4YoDPdIVhwwCGGnVKZ7noMojPnT0RR9+63R0+dN9qsqkH+BwG1kA8QYv+
 zIhNjBxSECXpH4SPUdceGdXvhie7HbyeNk/ArHBQ==
X-Received: by 2002:a05:600c:4e54:b0:4bb:7757:fe6d with SMTP id
 5b1f17b1804b1-4bdb254090cmr17254555e9.11.1797672446845; 
 Sat, 19 Dec 2026 01:27:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056841sm30662755e9.13.2026.12.19.01.27.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:27:26 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 09:27:25 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: d9eb7165a775aa7ce7eeb8e3ee6e2d229ce82d75
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 09:27:25 +0000
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8a1e185236515e103b028b126f8560d5a23158f7-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeqiz-000000006Ye-33l6
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: env_set: Clear the
 temporary copies of an env value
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0809214066356344350=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0809214066356344350==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ohBTnuAuQ5U="; charset=UTF-8

--ohBTnuAuQ5U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail )

Change subject: env_set: C=
lear the temporary copies of an env value
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Build-Request+1


-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702=
ba267e3
Gerrit-Change-Number: 2449
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem=
 Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-R=
eviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Hansaem Wi =
<hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Comment-Date: Sat, 19 Dec 2026 09:27:25 +0000
Gerrit-HasComm=
ents: No
Gerrit-Has-Labels: Yes

--ohBTnuAuQ5U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail">View Change</a></p=
><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail">change 244=
9</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie=
f6cb27f745adf127847bc1966732b702ba267e3 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2449 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;ha=
nsaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
omment-Date: Sat, 19 Dec 2026 09:27:25 +0000 </div>
<div style=3D"display:n=
one"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has=
-Labels: Yes </div>

</body></html>
--ohBTnuAuQ5U=--


--===============0809214066356344350==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0809214066356344350==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0809214066356344350==--

