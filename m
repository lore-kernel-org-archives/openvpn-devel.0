Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E1B606A687
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OXviqpdW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QCuEHpfs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YKjA/cdd;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bYhp6r5Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FLeRyq17E21n8E4xahWUnQlKHSoYsDYeoWRmH8k0jRc=; b=OXviqpdW+Fqo56+Pdp2oyuwQIR
	UnLRm5A47cbd6V/or0yXcO6Oz+IOXgJa3gnl1I+EOiQOZhcnuypVZA0zFsmmR3y37Cwtl8uE66MDO
	CG7f5C2cXtu7iVnv4tk5111chWfa7a0J+G0FXFUYXFYWFHivin74nKmPbH2TzCEpB7Z0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXx45-000000008DJ-3Ymf;
	Mon, 30 Nov 2026 08:48:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXx44-000000008DD-3Lti
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:48:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3pq/LXfEiR0/6+cBLDc1NMO99e+FJbtIixBTBfO38wc=; b=QCuEHpfsmW/GOztnMp1jIDBi2m
 cQnSwnhDYLZz36TlDkzzIu/ZkLQHkqsi6qMc7XUMqptYp945sISiWPme99iH3UbAv3MlQhwPktYBb
 vpzbIcdExBG+CqkRH1Ar/exW21dnbkc9Fvn2h3FKhLXvsgq4HKOPidIS4JBRqqKkAKKQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3pq/LXfEiR0/6+cBLDc1NMO99e+FJbtIixBTBfO38wc=; b=YKjA/cdduXuX6ugiKKC0PngItO
 //BhU2FdPDZQ8TqsUMPFY0s9bBwGeTvqbJNYTJwH67v7p1A3wnLVlWwsPtspF7OUlzSHsaWhu4NLe
 xUA++Dp/Z3Puoa4dKPAsz6dUSro1TG/mdM2DVWF0jjryR0CI7fK6nSiAd+TMTUVGOWCo=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXx43-000000006qu-1W20 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:48:48 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so86959355e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 00:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796028521; x=1796633321; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3pq/LXfEiR0/6+cBLDc1NMO99e+FJbtIixBTBfO38wc=;
 b=bYhp6r5Q8hqfXZL8vgQV71RCItTaypGGNkSwHdaxJJWpMKrVOjlGmsHwcJF8c8uivQ
 c5uBBQPeVWw8y5jw42lb7iW2zkE1PDsXNcnBy5vuAqIINt8ExeSU8JDHJ8Ayht5kwJb2
 hwEjMAwhzQvzCsoZLdyMG2QshplUoflM3/foVzHhy15Gc22MkFvPjPeabveVMNNVOIuf
 CiTcH8mTqRGsbahVBXjwvtLKgSoIKguzLMrHeBwYprI7PiClXW/zy6as5kuYOR6NM26o
 rzrDgGMksJPHitybSLLuIdEZBxvpXsdSn5ytM/QN8Ezd3DYYCIA90an2sHWq1UCnfzJN
 4iOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028521; x=1796633321;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3pq/LXfEiR0/6+cBLDc1NMO99e+FJbtIixBTBfO38wc=;
 b=nZJRC/aHwSZ05LqTqfBsJdZHt1Vhy2R3FJneo1s8MJ8vs1TMvwJY1a8Ud8xzp82Xuh
 hVdxaFWImXXilRsmiI5SXFfZ3orCPblpdv0Hi6fAib5KWmXh5U3N+YFTwVG8wF7glqQn
 Jumw0hLlf/Bb0QRghYnogofNxEVwoObm5J+o7AeadADrZtcAL0FJGt0yRK3hlC9W6c6G
 kuTgy5V8HwJfuHUFhlP1Kg7/L48TpTxkfoMlJLqxIwIwrTNBwn5l+/8kE0Ar0FldBYL6
 sqnYap9we9YQHJhd4feKKDqMDVuDj56tT1NVMCWVEV9EdQWSmwO7gjxL+zGw0qksE5EN
 e7GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHP6pjY0a/C1J/OBf6OEPsyR700q7B7S/Al/O8qb1OEKqMx0nKfn6JWCz5105kTBel1I6d7+59RQIuGIR/r@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9BTdWqb7IzlsAFTnFtfYe6/1rz1v1StEAgvLjMDU9b0RaRfDLh
 CRKJnTATmXE1Lp8iPtExtNTbg8HqPa5GPTrWOW0x2dYBzZ/hN0C055eukFoDvNmTpGe4LJuigWA
 VDGgrUeJa8XIvmgKg0LL9IiAcvqWThcQ2f0EYce/dNO4VqC4Suxgyu1ncp3/fDKzVylJM
X-Gm-Gg: AZFdTZf5SsL0g8U/96AH0tdH65+CqvLKcWNCvzvaObCgC4e3cz8KF30czVuHGKgau0U
 CYQIJgenHKLTf1pzs6uJ8am3K0w2mMK+TwwJ4YgONVl2B6wH8IVvEJYCgMktqacrjFwSl/k+El7
 3pVm5achJsPnTq3CSW5ctCVjo5Ddtz2w6uzaNXHn9WQ4rm8eK3/ALfis0Z6uPC31tDoZDNsoceZ
 atx+WGlHi06Q4QtOA4x+frA/HZl+WqsQCMW4vAkmVW7Ej40G80pxFJlYZ3kbWWo50wp7ipgpsHo
 dl/l32j07tOkkc/unHhrrPVQ5C/IbHrxgD+8aysfplAbpAPj+kLmQr8rq9PXLzHaVJGUBuHn2hr
 4iTnAWnh9k73hAIq9zr8mdBqS+8aKyQzMlve+Aw+M1v0R7sOvOexsS8po+UrAdKDbNU/5KXT8eW
 lJ6jqV3WzbIsK85cfC73LDozoTjCoSxdL7WYR8qkUOOE9kO68A0ZJ6c/vou6bsTFcXaIzxsp60m
 3AlmmrFg3iMwrxu2R5oJhHAICWYk7NGPRaV2Z7qc6xGoQu3yfbTS7OkbYZHS+Gzny2QVtbWrnwV
 82QVetuKs/CN8JyD5pOTQ2JknxTy90VYG+AWRINO1Z6fONTeri8zsbW1eFVAPtUIY2/J3eIJaLW
 TMFgmCG3x1EbfH8DsVyvW6Wyhvhiuy/69XJh3RJJRjmLGYeVzw51OCbhyNx+ti50Soym3SW4VdR
 Gy+611WypyCPYGnR8=
X-Received: by 2002:a05:600c:1d0a:b0:4a2:59:f568 with SMTP id
 5b1f17b1804b1-4bb8880ef6amr697006175e9.14.1796028520619; 
 Mon, 30 Nov 2026 00:48:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa397asm63849837f8f.48.2026.11.30.00.48.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:48:40 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 08:48:39 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I1d36996218c3c61f1f16e2c97f922afa66df6b66
X-Gerrit-Change-Number: 2234
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2234?usp=email>
X-Gerrit-Commit: 2e1f13a0cd97ca9a3b7aabc578b5600b7fcfd48a
In-Reply-To: <gerrit.1795207472000.I1d36996218c3c61f1f16e2c97f922afa66df6b66@gerrit.openvpn.net>
References: <gerrit.1795207472000.I1d36996218c3c61f1f16e2c97f922afa66df6b66@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1MjA3NDcyMDAwLkkxZDM2OTk2MjE4YzNjNjFmMWYxNmUyYzk3ZjkyMmFmYTY2ZGY2YjY2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3f5a0a44bed566b246b6ccc9ecf25368ad375a29-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXx43-000000006qu-1W20
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: openvpnserv: check
 room for the DHCPv6 name server separator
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1041525415602073337=="
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1041525415602073337==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8j5SRO3g8Lg="; charset=UTF-8

--8j5SRO3g8Lg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2234?usp=3Demail )

Change subject: openvpnserv: check room for=
 the DHCPv6 name server separator
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

openvpnserv: check room for the DHCPv6 name server s=
eparator

GetItfDnsServersV6() added a separator between addresses even if =
only
the terminating zero still fit into the buffer, overwriting it, and
re=
lied on inet_ntop() failing with a zero size buffer afterwards=2E

Return E=
RROR_MORE_DATA before adding the separator instead=2E

Change-Id: I1d369962=
18c3c61f1f16e2c97f922afa66df6b66
Signed-off-by: Heiko Hund <heiko@ist=2Eeig=
entlich=2Enet>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL=
: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2234
Message-Id: <202611221119=
40=2E31671-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom=
/openvpn-devel@lists=2Esourceforge=2Enet/msg41781=2Ehtml
Signed-off-by: Ger=
t Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpnserv/interactive=2Ec
1=
 file changed, 6 insertions(+), 1 deletion(-)




diff --git a/src/openvpns=
erv/interactive=2Ec b/src/openvpnserv/interactive=2Ec
index 3df7ef7=2E=2E51=
33544 100644
--- a/src/openvpnserv/interactive=2Ec
+++ b/src/openvpnserv/in=
teractive=2Ec
@@ -2229,7 +2229,12 @@
         {
             if (i !=3D 0)
=
             {
-                /* Add separator */
+                /* Add=
 separator, if there is room for more than the terminator */
+             =
   if (s < 2)
+                {
+                    *size =3D 0;
+       =
             return ERROR_MORE_DATA;
+                }
                 *p=
os++ =3D ',';
                 s--;
             }

-- 
To view, visit http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2234?usp=3Demail
To unsubscribe, or =
for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I1d36996218c3c61f1f16e2c97f922afa66df6b66
Ge=
rrit-Change-Number: 2234
Gerrit-PatchSet: 3
Gerrit-Owner: Heiko Hund <heiko=
@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--8j5SRO3g8Lg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2234?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">openvpnserv: check room for the DH=
CPv6 name server separator<br><br>GetItfDnsServersV6() added a separator be=
tween addresses even if only<br>the terminating zero still fit into the buf=
fer, overwriting it, and<br>relied on inet_ntop() failing with a zero size =
buffer afterwards=2E<br><br>Return ERROR_MORE_DATA before adding the separa=
tor instead=2E<br><br>Change-Id: I1d36996218c3c61f1f16e2c97f922afa66df6b66<=
br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt;<br>Acked-=
by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2234<br>Message-Id: &lt;20261122111940=2E3=
1671-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom=
/openvpn-devel@lists=2Esourceforge=2Enet/msg41781=2Ehtml<br>Signed-off-by: =
Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpnserv/in=
teractive=2Ec<br>1 file changed, 6 insertions(+), 1 deletion(-)<br><br></pr=
e>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
<span>diff --git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/intera=
ctive=2Ec</span><br><span>index 3df7ef7=2E=2E5133544 100644</span><br><span=
>--- a/src/openvpnserv/interactive=2Ec</span><br><span>+++ b/src/openvpnser=
v/interactive=2Ec</span><br><span>@@ -2229,7 +2229,12 @@</span><br><span>  =
       {</span><br><span>             if (i !=3D 0)</span><br><span>       =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
  /* Add separator */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                /* Add separator, if there is room for more than the term=
inator */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
      if (s &lt; 2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                  *size =3D 0;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                    return ERROR_MORE_DATA;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                }</span><br><span>      =
           *pos++ =3D &#39;,&#39;;</span><br><span>                 s--;</s=
pan><br><span>             }</span><br></pre><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2234?usp=3Demail">change 2234</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2234?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:=
none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-B=
ranch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I1d3699=
6218c3c61f1f16e2c97f922afa66df6b66 </div>
<div style=3D"display:none"> Gerr=
it-Change-Number: 2234 </div>
<div style=3D"display:none"> Gerrit-PatchSet:=
 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hund &lt;heiko@i=
st=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;open=
vpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--8j5SRO3g8Lg=--


--===============1041525415602073337==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1041525415602073337==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1041525415602073337==--

