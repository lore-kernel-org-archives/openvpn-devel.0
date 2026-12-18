Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90AC606A686
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=K+cDkE+R;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=b3CGOzjl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MKp6ADpl;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WJWRxoCJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=aAhQjXN1raGeuD0roPxJ5j+p+hIkFf8GS7SVqDIa/hA=; b=K+cDkE+RtMxbCgFleErR4c2E5U
	xuWVX3dChmMTo5Zo5qdo40o/tc9EAFJ5Qg14OmgforAXWyb4f1prHyP12N097dCTRjPt+jLoGAMpA
	Sru1/JicDu6o/ahpqQMwpassQuWvYvbzKHsUqRoZKnRh0jSHngDvYHnfSMNaLwY9Bk1Q=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZcz-000000007Ol-3Bq5;
	Fri, 18 Dec 2026 15:12:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZcy-000000007Oe-2UpJ
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:12:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:Date:From
 :Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4xFEW6hCAqzEr2nEHA6mt0AzycSsUGA9Tw15nbt0clQ=; b=b3CGOzjlSE/P+29lsmZOMfQtS9
 DVm6x6CdfrRi4PwW7f6iQ/uqFPPcDdy/lwHFWPztgsUkCSr1/PEa/G2iehhxIVofMP+IXF5ZSNHD7
 WN1poE1izZPIiYYS//Yd/xFikqXFfN2Z9pz9RGpI6gl3i6mXyr/iJMDZTiYuehgU6E+k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:Date:From:Sender:To:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4xFEW6hCAqzEr2nEHA6mt0AzycSsUGA9Tw15nbt0clQ=; b=MKp6ADplLryT3O4vU9OiYYhYVQ
 XnCNtU0nAs/9YqOlVnu3nBbJhPVL2hPTfn33hee6uZ6Q5vpNFVuMTCeEg8W8uy8RWr6xbXRsIWwjc
 /dBGnqYTXcUHcj9dpm7LeizPvfF7SLfQ8M1mIYw7HkHmaG+VpUt23EVEjg+ibqPii0Sk=;
Received: from mail-ej1-f44.google.com ([209.85.218.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZcx-000000001HF-09D8 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:12:12 +0000
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c567aacc198so351038266b.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 07:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797606724; x=1798211524; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4xFEW6hCAqzEr2nEHA6mt0AzycSsUGA9Tw15nbt0clQ=;
 b=WJWRxoCJRlQMBaLlOGsq5CF7eFYZChmEg87bQjUi0r2Z28Mi7LayX8x3VsBQtA4pFu
 7/Bb+XOXYGTJJ6egETq9r9A8VJhvjJoxyy0sqOasC09JMxPgbRsfs7ymF2S56/7ol8fX
 ILZ9J3wsGc0aE+cZpUH5WSmrK/Lk11ytrgABcrttGprqFyYH6ksCv8UNhngDYKQiprvB
 o3NX9OMsGj2csx0+HvfZpTzk8aAtQ8QMTmpx4ltziednLeaxZrLrED7o76dfDN2jbixE
 JIqJSctkwHUNAjLlGzxo+TyEtO2Arpw6saoXSQwZ6F8j7YFHyHisxStt6yLzZr5gJ1NI
 SmIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797606724; x=1798211524;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4xFEW6hCAqzEr2nEHA6mt0AzycSsUGA9Tw15nbt0clQ=;
 b=dQGgSVqF+XMHQUnU3onZf21xLI49WG3BltmWM8bde0tlq0mOKn8g8PsmeFDBe8SiEO
 M0xT3zx9IsV8xIXdPgehDH9Lq4IClfIRFKsFSAVLaA3XjEOYnuAritwHiBKIAMGRJDes
 OpM7UchVbeHGAfUxj/FD+Dkel0WE/AtNIwZaczET6TwIX0Qq9vDdkCw0lHKceD4a4fRQ
 SO8XAH4jKR2r2mlR9JV9BwbAEWRy+pSfAB73Xrge2Ll7Ih18MeBolL2UxH6oQflzPoCw
 6kpwJIIKhAHqPUXdKCG0kW6FTm70cG0ZKr/Df3C8xGjyJvZnAtpwc4Ms1SVG3eaSTFNg
 TNvw==
X-Gm-Message-State: AB4q+uGmQl0HlMMqMxlocLqmk8NhaVugZ4YfxjUprPlH/zEDyVm2c1qp
 W+fmjFzRahzrX5xSdb/GvexL+JF5Tbt1bbMehmkh+AHbQRVFKEpkMhoAMI4EM5dRoglG7buBdEi
 dS0cFbkYTYei/17ckuDzQNnLzqLn9ycL00lDPUzd+8BqJZf76dTB+i2jk91prdbCCG+bY0makV1
 IGfZqJaQ==
X-Gm-Gg: AZFdTZdftzTZFLZ9YBsOT0LY65shAvfz89YzoUWvK9LT69e5mLEEaMe+vJio+bdgCH0
 qokwBgfd9ArHKhxRalOFaz1PyU8ShOgHHMflopt3HSTJVdtKQ61ITfC+bsSIIMvdj3lGzFDCOAN
 euxCBTPWI3TqI50tNIRJqq2TEWw2Qhcs/21BvWURlmpBU596ecfnxdlOIynD2QJ1KjkC0uR4UTp
 39LxKzW7tZ1EbA8WbQ4+3/8sGZ0ux4oL2/lIbVOI5go/LXeBURfSE8NbfFV7DFPqk7jhNrdTlyA
 ntoOYklnAnTP3DQ/Tvi+ryn9x5FZrR9gQFqI7+6ClbI6hWgaW/tnY5Bvw7+IoFPpUfmnLlbQJya
 jUprxuqY6byxtZ1COlz4eKgK2TUApgZx0/MV+t15ICe4GwB2F/KI+cDdo9dJ5T9/RfctduL4g40
 +qjTqk76IqCrNfKH9nQy6v9q6vqU5HcVDr6D1V28B4T8y3rO2etA8AshE1938bmc99rn8NEQQ7P
 4S++i59ruPuclNtsnP2E2npstfEJPdW8zLf7AGfcYJDsVW7baIIHpMsE9AZhzArRgcWt5XAeQvK
 MQzMbk+HnM8W0Hrk3IoGE13J8bew7+Yn+6/PqKBu6c1v9QixG/KAjprWWinxSvEaUVQYzByxaFW
 638yUajMOss9GjFJSvC4Y2d5dMMYPUjJNVGNYMa4YFszkdr2eZgu9hoG1+wTzdYUYJSLBh1U05t
 PpXhvvd8TDxJHA+6h3zSb83jbr/7eHwrEDAdYw/Q==
X-Received: by 2002:a05:600c:8b58:b0:4bc:1a45:73ed with SMTP id
 5b1f17b1804b1-4bd9e0faa82mr111900845e9.35.1797606713881; 
 Fri, 18 Dec 2026 07:11:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2aa172sm2059285e9.5.2026.12.18.07.11.53
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:11:53 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 15:11:53 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1
X-Gerrit-Change-Number: 2446
X-Gerrit-Project: openvpn-rfc
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn-rfc/+/2446?usp=email>
X-Gerrit-Commit: cdcd03463afdbd360166c324d3d0822fb7f24b92
References: <gerrit.1797606712000.If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjA2NzEyMDAwLklmMWI2ZTI5MGFhMDU4YmE3ZmMzZWZiNWI5NGFlNDBmNGUyZmNhNWQxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0f3e350c43d42b239674b8fb9ad068fe558469d6-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xeZcx-000000001HF-09D8
Subject: [Openvpn-devel] [S] Change in openvpn-rfc[master]: Add special
 AUTH_FAILED message to indicate missing ACC support
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5989148252076425902=="
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5989148252076425902==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CCCT+GjInUo="; charset=UTF-8

--CCCT+GjInUo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Arne Schwabe has uploaded this change for review=2E ( https://gerrit=2Eopen=
vpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail )


Change subject: Add special =
AUTH_FAILED message to indicate missing ACC support
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add special AUTH_FAILED message to=
 indicate missing ACC support

Change-Id: If1b6e290aa058ba7fc3efb5b94ae40f4=
e2fca5d1
---
M openvpn-wire-protocol=2Exml
1 file changed, 27 insertions(+)=
, 0 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn-r=
fc refs/changes/46/2446/1

diff --git a/openvpn-wire-protocol=2Exml b/openv=
pn-wire-protocol=2Exml
index 538a192=2E=2E8d95b31 100644
--- a/openvpn-wire=
-protocol=2Exml
+++ b/openvpn-wire-protocol=2Exml
@@ -2508,6 +2508,8 @@
 
 =
AUTH_FAILED,TEMP[keywords]:message
 AUTH_FAILED,TEMP:message
+
+AUTH_FAILED=
,ACC[keywords]:message
           </sourcecode>
         </t>
         <t>
=
@@ -2539,6 +2541,31 @@
           that the VPN connection can currently not=
 succeed and instructs the client to retry in 42 seconds again=2E
         =
</t>
         <t>
+          The <tt>AUTH_FAILED,ACC</tt> message indicates=
 that the authentication failed because of missing app custom control
+    =
      announcement (via <tt>IV_ACC</tt>)=2E If the client supports the requ=
ested ACC protocol the client can take the necessary
+          actions to =
enable that protocol and then reconnect=2E This might include notifying/ask=
ing the user to enable that protocol=2E
+          This is for example nece=
ssary when the protocol allows the server to excercise more control over th=
e client like a device
+          posture
+        </t>
+          <t>
+   =
       The keywords of <tt>AUTH_FAILED,ACC</tt> are comma separated
+      =
    keys/values=2E Currently defined are:
+
+          <ul>
+            <l=
i> <tt>protocol list</tt> - The names of the missing procotocols=2E The pro=
tocols are seperated by spaces=2E </li>
+            <li> <tt>user base64us=
ername</tt> - A base64 encoded username to use like <tt>auth-token-user</tt=
>=2E</li>
+            <li> <tt>pass base64password</tt> - A base64 encoded=
 password to use like a <tt>auth-token</tt>=2E</li>
+          </ul>
+     =
     The optional username and password are to avoid having to do the authe=
ntication again, e=2Eg=2E when there is external web authentication or mult=
i factor
+          involved and instead have a username and password that =
the server can use to tie a returning client to an already established serv=
er state=2E
+          </t>
+          <t>
+          For example a server =
that might send <tt>AUTH_FAILED,ACC[protocol flower power]: This server req=
uires the flower and power app custom protocol to enable=2E Upgrade your cl=
ient to Flower power version 42 and try again=2E</tt> to indicate
+        =
  that the VPN connection can currently not succeed and instructs to enable=
 the flower and power protocol=2E A client that
+          does not underst=
and this special AUTH_FAILED message or does not support the protocols that=
 the server request, should show
+          the message to the user=2E
+   =
     </t>
+        <t>
           The client will announce the capability o=
f understanding <tt>AUTH_FAILED,TEMP</tt> message by setting the
          =
 IV_PROTO_AUTH_FAILED_TEMP bit in the IV_PROTO <xref target=3D"peerinfo">pe=
erinfo</xref> client variable=2E A client that does not understand the <tt>=
AUTH_FAILED,TEMP</tt> message
           will treat this recoverable error =
as a non-recoverable error=2E

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn-rfc/+/2446?usp=3Demail
To unsubscribe, or for help writing=
 mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

G=
errit-MessageType: newchange
Gerrit-Project: openvpn-rfc
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1
Gerrit-Chan=
ge-Number: 2446
Gerrit-PatchSet: 1
Gerrit-Owner: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--CCCT+GjInUo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Arne Schwabe has =
uploaded this change for <strong>review</strong>=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">Add special AUTH_FAILED message to indicate missing ACC su=
pport<br><br>Change-Id: If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1<br>---<br=
>M openvpn-wire-protocol=2Exml<br>1 file changed, 27 insertions(+), 0 delet=
ions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn-rfc refs/changes/46/2446/1</pre><pre style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;"><span>diff --git a/openvpn-wire-pr=
otocol=2Exml b/openvpn-wire-protocol=2Exml</span><br><span>index 538a192=2E=
=2E8d95b31 100644</span><br><span>--- a/openvpn-wire-protocol=2Exml</span><=
br><span>+++ b/openvpn-wire-protocol=2Exml</span><br><span>@@ -2508,6 +2508=
,8 @@</span><br><span> </span><br><span> AUTH_FAILED,TEMP[keywords]:message=
</span><br><span> AUTH_FAILED,TEMP:message</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+AUTH_FAILED,ACC[keywords]:message</span><br><span>           &lt;/sourc=
ecode&gt;</span><br><span>         &lt;/t&gt;</span><br><span>         &lt;=
t&gt;</span><br><span>@@ -2539,6 +2541,31 @@</span><br><span>           tha=
t the VPN connection can currently not succeed and instructs the client to =
retry in 42 seconds again=2E</span><br><span>         &lt;/t&gt;</span><br>=
<span>         &lt;t&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+          The &lt;tt&gt;AUTH_FAILED,ACC&lt;/tt&gt; message indicates t=
hat the authentication failed because of missing app custom control</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+          announcement (via=
 &lt;tt&gt;IV_ACC&lt;/tt&gt;)=2E If the client supports the requested ACC p=
rotocol the client can take the necessary</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+          actions to enable that protocol and then re=
connect=2E This might include notifying/asking the user to enable that prot=
ocol=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          Th=
is is for example necessary when the protocol allows the server to excercis=
e more control over the client like a device</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+          posture</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        &lt;/t&gt;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+          &lt;t&gt;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+          The keywords of &lt;tt&gt;AUTH_FAILED,ACC&l=
t;/tt&gt; are comma separated</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+          keys/values=2E Currently defined are:</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+          &lt;ul&gt;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            &lt;li&gt; &lt;tt&gt;protocol list&lt;/tt&g=
t; - The names of the missing procotocols=2E The protocols are seperated by=
 spaces=2E &lt;/li&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            &lt;li&gt; &lt;tt&gt;user base64username&lt;/tt&gt; - A base=
64 encoded username to use like &lt;tt&gt;auth-token-user&lt;/tt&gt;=2E&lt;=
/li&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
&lt;li&gt; &lt;tt&gt;pass base64password&lt;/tt&gt; - A base64 encoded pass=
word to use like a &lt;tt&gt;auth-token&lt;/tt&gt;=2E&lt;/li&gt;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+          &lt;/ul&gt;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+          The optional usern=
ame and password are to avoid having to do the authentication again, e=2Eg=
=2E when there is external web authentication or multi factor</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+          involved and instead ha=
ve a username and password that the server can use to tie a returning clien=
t to an already established server state=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+          &lt;/t&gt;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+          &lt;t&gt;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+          For example a server that might send &lt=
;tt&gt;AUTH_FAILED,ACC[protocol flower power]: This server requires the flo=
wer and power app custom protocol to enable=2E Upgrade your client to Flowe=
r power version 42 and try again=2E&lt;/tt&gt; to indicate</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+          that the VPN connection ca=
n currently not succeed and instructs to enable the flower and power protoc=
ol=2E A client that</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
          does not understand this special AUTH_FAILED message or does not =
support the protocols that the server request, should show</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+          the message to the user=2E=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &lt;/t&gt;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &lt;t&gt;</s=
pan><br><span>           The client will announce the capability of underst=
anding &lt;tt&gt;AUTH_FAILED,TEMP&lt;/tt&gt; message by setting the</span><=
br><span>           IV_PROTO_AUTH_FAILED_TEMP bit in the IV_PROTO &lt;xref =
target=3D&quot;peerinfo&quot;&gt;peerinfo&lt;/xref&gt; client variable=2E A=
 client that does not understand the &lt;tt&gt;AUTH_FAILED,TEMP&lt;/tt&gt; =
message</span><br><span>           will treat this recoverable error as a n=
on-recoverable error=2E</span><br></pre><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail">change 2446</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Dema=
il"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div st=
yle=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"di=
splay:none"> Gerrit-Project: openvpn-rfc </div>
<div style=3D"display:none"=
> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-I=
d: If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1 </div>
<div style=3D"display:n=
one"> Gerrit-Change-Number: 2446 </div>
<div style=3D"display:none"> Gerrit=
-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe=
 &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ger=
rit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div=
>

</body></html>
--CCCT+GjInUo=--


--===============5989148252076425902==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5989148252076425902==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5989148252076425902==--

