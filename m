Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CFC606A33A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WQGcEoFY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=W+84Hp/j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XLmdS5Wb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AjCpsdl5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TyQRJ/WZ6sGABOxp0mLHeoCg+FGV93C9zpcUQNnKIcQ=; b=WQGcEoFYjf0IuAzj1u8EZP0TBM
	Y+jvQ05fgULKg2sbEMjc8F0DhzudkH587pBaVTG9K/ho8XwG186kK9Y7l2jRRPDhEJm2BfMl0Vr5r
	kVwNVvlpHC2GoMyfcBas72nHyYDPBEWcnG16jV/IB64BPQA+hhX+P8veaX5KEQ7+IwR4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXwcb-000000005JZ-2Hr0;
	Mon, 30 Nov 2026 08:20:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXwcZ-000000005Hb-2r52
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:20:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Uf03atZHyeBgfKXGROFKWXrRrc4fJZ5nPhqfEZUAr00=; b=W+84Hp/jNgi17KNpzkIuv1TDKQ
 bs+9xB5UT6bOMa6Xi03KdcDkvRu8VXzFXVD5LY6WLBI6vY7wo0XCBtnfrDOD/TYftY5FjdYuGr7sU
 0nI917Umh9lNwgzA2iK4Uh2HSM0YhNZrYVM1BDgazFrJb13SzaQva/DtoD7gHSaSvEN0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Uf03atZHyeBgfKXGROFKWXrRrc4fJZ5nPhqfEZUAr00=; b=XLmdS5WbtFnA9jQpncftinaEtD
 Lphaj4XbFbQorHxAOYOuB3Bqf0nTyydc4ceco1pieiJrqUtXkCP5w0RHaEbSMF1W6CGkpSA8BaoEv
 oYVPZXnn9hjYbcpC9ySj1mU79oFDsCs4EC392eAoPi0kR1XQLvyC5eERZAtOTpgpCHX4=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXwcX-0000000050Y-3tPO for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:20:23 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-48e47347279so6146005f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 00:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796026815; x=1796631615; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Uf03atZHyeBgfKXGROFKWXrRrc4fJZ5nPhqfEZUAr00=;
 b=AjCpsdl5HGAQDbM61rxa8YDfJokm2d2ifV3pjk5+gdIVDY9ujgciTdnl8NUotKDD1y
 pzypkmQrUYMjTCwom3IxI9XfiHXThnHkcvjm0UZsAcnVSV4iVDYBhILtT2oDfPMlbpa4
 CDHV4NEqwkTEPxOhkX0h3MB1+O0RVjM9BPezoFfWbUqDG32GSchIhu+nfP3S+S6UOK5O
 Dv6dUilnUJ/BNQBpU3tgilPos1xe9Qf03hbI+a8Ss2yzPg1QSS8nDUVCcbhMQHnjR3Ej
 IR0uzxJ8iGMrf4tyhESGgO20T5BAgbvsFRKSMlUvBzygHrlglIuRyQLBqofGqYcFTIqt
 OeqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796026815; x=1796631615;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Uf03atZHyeBgfKXGROFKWXrRrc4fJZ5nPhqfEZUAr00=;
 b=X6Mqa1bCjmoZtfXenZaplXmYoTbBU3ccf3LrWP9Udhk1jRWJhHqfmwEOy16ZuhXwRd
 MkbjnKlgy1o/ux9vIo7PKbiqpY1BREDKOfvzsFxrMVIuBgeEenbxiW2knm5xNxKfuAKE
 FB7gZS8UUA8fTOrIN247jbQXcDL2kMlFz5hqkhZiHR80vaQxsoyhBzyB1hJKKqIFBO4E
 IVcxTrbW3HERT0Li/8wQqUsBoL3oQqKLBa7hpA2dyoARpSX4IhSHn+wK0rjUIjAUU7v3
 SN44adbJT2C0rl7RLzOUI0/+xua2mNLDJFjhYdQ8shpCSv/8Gyj3LqU/9us6ClKVVr1B
 BBCA==
X-Forwarded-Encrypted: i=1;
 AL+hErGoBZq5/arO8m4jDhModZvAhZhRjKekno5RgQvgNPfVyuon4NpE3m9LK80E9EFqyNfdmrz/Uwa3AwoBbGBb@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/HjwiLfloizDXUxPOHSdBjpAhHY5I0NrLjFr9Nwfb19Jta37S5
 rDXcHPE1uSLd60ZH9yQ+/XgG0DCqxNLwt4cLUSXoJ4jwK0Bh9btRqmpG6jNUJTM2VQwYW7ErxZ/
 4fEBwAePqn+t5hSEpAiayivpvGHzSko5F60iv+lNR6CkHZHIEFP10KPa0KqWxbm6FYu9m
X-Gm-Gg: AZFdTZds8puv+j326ws82wAoe5UnFoflxV7XzKU0eLk96cnjIxAsIugQjVlfp+yNUI1
 0X1U6J/I7Z5GcXA5L96R/yQww9k5FFOH+1Tac+KuB5aKdXLPwglhzJ3ZHFOrD6DHolazdnZnemU
 9HGuen/vCVJUoEbgG3FGPm2eV1KmbXwmopLhbV7UbnnTd6eFEQeEUE9Bmep7luWlLipsmvldTKl
 nVScIJWGWyYFc7KwNx6v9ASbg3kskvK3shwAw02qOdl77smzcSxXCvU9+K98bUuwrSxBHgX+jSh
 c3FpqpuzMBI59qL64aVjum/Y0pXtuFIu7oGqFiiuypMmiFVJOFMku/7vsSBL4+mE0m/gLD6HyJJ
 ixuFT9k6lvNVGsWFVdwZ1yUxp3s9bdW+mYzgOpP2vdSxe++9ONp01HmSG1c+sNIW7+smyTxhkN0
 JAhXQZtfGJOn1XoFcIHgbe4EcIATmPGgm5mXnXHB6P1OtQN2FFJFAWE/P7dD+NKHp/LPB17XDne
 HCCaRFlaCpcJz7JK41B4UriLRVn8v1LuYDakldClFc07bEi36d4w4O2YfoCeKbwAr0JABnSqaXr
 5u9G7EQ9PJUg3vk4M2RP1DWc8dcPX6kiePBJXP5+nKwJ2tzOj+7daOB9lGFx8ZyfdKiM7QVACDM
 9TrYZmbPhcYgOJWRkr7L0I9mJpsQKpNc5AWdxMTYRAXbUc++aJwAnAH3SYy2fWSiXMC62YJKJ4R
 D81OmxtT6tnUJMRl8=
X-Received: by 2002:a05:6000:400b:b0:4a8:dbbd:69ab with SMTP id
 ffacd0b85a97d-4abb4f58c75mr62560116f8f.27.1796026815120; 
 Mon, 30 Nov 2026 00:20:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c4353d6sm60505738f8f.56.2026.11.30.00.20.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:20:14 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 08:20:14 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ib65ceb898d23777663c32241156d597918a24ffb
X-Gerrit-Change-Number: 2114
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2114?usp=email>
X-Gerrit-Commit: 2a56543c2044db9d604ba289a1a528f8ced24c55
In-Reply-To: <gerrit.1793747232000.Ib65ceb898d23777663c32241156d597918a24ffb@gerrit.openvpn.net>
References: <gerrit.1793747232000.Ib65ceb898d23777663c32241156d597918a24ffb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNzQ3MjMyMDAwLkliNjVjZWI4OThkMjM3Nzc2NjNjMzIyNDExNTZkNTk3OTE4YTI0ZmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1a1ba12f9435da8fdac8e522345aaeeab858e5bc-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXwcX-0000000050Y-3tPO
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: don't
 stop if the next pipe instance cannot be created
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 heiko@ist.eigentlich.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5532569918180807848=="
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5532569918180807848==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="VzrCnE2kcys="; charset=UTF-8

--VzrCnE2kcys=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2114?usp=3Demail )

Change subject: openvpnserv: don't stop if =
the next pipe instance cannot be created
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

openvpnserv: don't stop if the next pipe insta=
nce cannot be created

If creating the next client pipe instance failed, th=
e service stopped=2E

Drop the client and keep listening on the current ins=
tance instead=2E
Handing it to a worker would leave no instance to listen o=
n=2E

Change-Id: Ib65ceb898d23777663c32241156d597918a24ffb
Signed-off-by: H=
eiko Hund <heiko@ist=2Eeigentlich=2Enet>
Acked-by: Frank Lichtenheld <frank=
@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2114
Message-Id: <20261129185742=2E26723-1-gert@greenie=2Emuc=2Ede>
URL: ht=
tps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg4=
2164=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src=
/openvpnserv/interactive=2Ec
1 file changed, 10 insertions(+), 0 deletions(=
-)




diff --git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/inter=
active=2Ec
index 662b4e6=2E=2E3df7ef7 100644
--- a/src/openvpnserv/interact=
ive=2Ec
+++ b/src/openvpnserv/interactive=2Ec
@@ -4303,6 +4303,16 @@
      =
   {
             /* Client connected, spawn a worker thread for it */
    =
         HANDLE next_pipe =3D CreateClientPipeInstance();
+            if (=
next_pipe =3D=3D INVALID_HANDLE_VALUE)
+            {
+                /*
+=
                 * Drop the client and keep listening on this instance=2E H=
anding
+                 * it over would leave no instance to listen on=2E
=
+                 */
+                DisconnectNamedPipe(pipe);
+         =
       ResetOverlapped(&overlapped);
+                continue;
+          =
  }
 
             /* Avoid exceeding WaitForMultipleObjects MAXIMUM_WAIT_O=
BJECTS */
             if (handle_count + 1 > MAXIMUM_WAIT_OBJECTS)

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2114?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib65ceb898d23777663c3224115=
6d597918a24ffb
Gerrit-Change-Number: 2114
Gerrit-PatchSet: 2
Gerrit-Owner: =
Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichten=
held=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>

--VzrCnE2kcys=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2114?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">openvpnserv: don&#39;t stop if the=
 next pipe instance cannot be created<br><br>If creating the next client pi=
pe instance failed, the service stopped=2E<br><br>Drop the client and keep =
listening on the current instance instead=2E<br>Handing it to a worker woul=
d leave no instance to listen on=2E<br><br>Change-Id: Ib65ceb898d23777663c3=
2241156d597918a24ffb<br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Eeigentlic=
h=2Enet&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<=
br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2114<br>Message-I=
d: &lt;20261129185742=2E26723-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https:/=
/www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42164=
=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>-=
--<br>M src/openvpnserv/interactive=2Ec<br>1 file changed, 10 insertions(+)=
, 0 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;"><span>diff --git a/src/openvpnserv/interactive=
=2Ec b/src/openvpnserv/interactive=2Ec</span><br><span>index 662b4e6=2E=2E3=
df7ef7 100644</span><br><span>--- a/src/openvpnserv/interactive=2Ec</span><=
br><span>+++ b/src/openvpnserv/interactive=2Ec</span><br><span>@@ -4303,6 +=
4303,16 @@</span><br><span>         {</span><br><span>             /* Clien=
t connected, spawn a worker thread for it */</span><br><span>             H=
ANDLE next_pipe =3D CreateClientPipeInstance();</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            if (next_pipe =3D=3D INVALID_HANDLE=
_VALUE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                /*=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 * =
Drop the client and keep listening on this instance=2E Handing</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                 * it over would=
 leave no instance to listen on=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                 */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                DisconnectNamedPipe(pipe);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                ResetOverlapped(&amp;=
overlapped);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
         continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           }</span><br><span> </span><br><span>             /* Avoid exceed=
ing WaitForMultipleObjects MAXIMUM_WAIT_OBJECTS */</span><br><span>        =
     if (handle_count + 1 &gt; MAXIMUM_WAIT_OBJECTS)</span><br></pre><p>To =
view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2114?usp=
=3Demail">change 2114</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2114?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div=
>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D=
"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> G=
errit-Change-Id: Ib65ceb898d23777663c32241156d597918a24ffb </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Number: 2114 </div>
<div style=3D"display=
:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC:=
 openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</bo=
dy></html>
--VzrCnE2kcys=--


--===============5532569918180807848==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5532569918180807848==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5532569918180807848==--

