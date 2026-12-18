Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960AA606A338
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZR74p6aQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KK24w8iO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nWecS8A0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dx8lAbjT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yY8MN9BJQL6g3le6oHqJTqToKyQaRI1Fjc91GPd7HS0=; b=ZR74p6aQ3GgLClTcKDa0G1P6ry
	fsiGfrlSFSAroce7ZuWHIxEwpC+zQ7KPSG5YAsWXwHFSd736FA6uilqIZFfYB5OzNKhBFzGHusFA3
	YplVHVR1oCHfB8pQH0mc+WE9y7Roq8+z9BTGvCjyMno/II3Gp9RhFpBHE4mXKGiUgYJM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZo0-000000000eh-2TvT;
	Fri, 18 Dec 2026 15:23:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZnz-000000000ea-2Vpo
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:23:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=E8txtjrce6f396NET9f/0LcV32zIXpz2YxtGEFxlQ2s=; b=KK24w8iO6W54rCQeMVL2U8zQ9V
 78mopQJ1dtyq6dgI3jBqV3Y3TRx2CkmfnfYyC0cPRzS5zeHzSBGhVni4tnGI9orZiQVHVf38P9eNE
 mcPtaVkfBZ9w84rBS1e00Nah9ksPr2fgIijLekbXpvyaVPtktKWEr706lazRE2zOGhR4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=E8txtjrce6f396NET9f/0LcV32zIXpz2YxtGEFxlQ2s=; b=nWecS8A0fo3wrVH73QTpMoqDA5
 I9KvF4t7H36gHojTGnnnmZlrFW2LQhCQFfNELncusuiipt3Fe0bmlsbotLwZUpdqy8q/fbHDBDhRZ
 f9XE1wIJZAJIyV781lhr8V1fLzoPRM2VvHYfuUYWOsYdYtIcyBTbPDGTesmfu/blQ45w=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZny-000000007dK-0Fqt for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:23:35 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso16882655e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 07:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797607407; x=1798212207; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=E8txtjrce6f396NET9f/0LcV32zIXpz2YxtGEFxlQ2s=;
 b=dx8lAbjTsSwE+RGfAs1OGBhehZ2mzXjyrWObOCfbZSZA0WosH6QA4bwJ3r2HUwJir9
 QxN+uyQIhuKXqU0PpeYO0+Bb/YoB+ZMVK7/GFVk8a9+hkdMDKOhxVUcLZpi1mOybykDr
 zBnE90Abwr0MauMvoLBhTYCUrfq7znKa7KXGoW2r4e2IlCTv8m8IDIL77CD8On3Uj3Tr
 bgS8i5YleLsGw/RjzYy47pHyrBkKArvyKHMRU7PwXO/Ng7/Am6v1VxcCs8WvpbJCV2GM
 dRDo+rWH7A7rSr829yFuUcWvE+M14e1JVHhghcFJX0noD/aJFWoElbY6R55k7Oiit0tc
 513Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607407; x=1798212207;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=E8txtjrce6f396NET9f/0LcV32zIXpz2YxtGEFxlQ2s=;
 b=iai04u/Eq9zNXl410EtsZEwInppr4MpZBZuYJ73o59JCShmYrH5EfCXqjGUYg0VZ7e
 sDkgYVRr+hx80h0u/rVoR3hz+dvy1748jQ0Gi7J4VkW82pCxGpCjdNtApZze5XaFqqGO
 9xVEyWYfXmgcxqttUQ+yjq+PN/WkAdQQTTUSH57BCIEoLzkUh/d7X5tXzSdPLFcdpxAG
 lOMWLW3bzPJIjE+4VsaiCJHYmS/kmXU4nVRGHgmmcQZ0DSdPVJKw0DCq+fnviWTlY92p
 hLxGJyCgTt5aVlphlbBUB6ZMXGPtRTgnDUJ1fQut28xjIM210Bl72mfh5GXMgu4j16Ra
 FGMA==
X-Gm-Message-State: AB4q+uGuYf/CPmMF/iYecSTjttfXzmOWYJeErwKaH4aw8w5zs1XRxQkP
 0BilHqVrjQYNapUKsqau2Cd2+0SUJVaMP2cgBQfwOqPwLeOhL8RcabdrIh4Eey2j9IswIJzA/hc
 NIItbrxsca9Q5LJnZPufPlJUESHetMPq1Bu5QVZDWvhx7J+62hQNZRG91Vtj0gEl3MEvAF79vBQ
 VmxJADbw==
X-Gm-Gg: AZFdTZfMgpfPmaJDsG48t7JwUvXaKxEZH5qqPNn15IOT8jzkyovCQl1Y/2SkoroSymI
 O3Z0seGtN4zAVeU93h2FpnhHfwozqTPGKNepzbYNLo3PJ+s7jm02ov5LaPzWKieyyfAq/86+bzd
 Yeq39/ljlRkfbJoa9+wiKFEzTYTBgiYuCBraxOlIeN2+Od6Wrar+iuEBmuMnINvg9ME+8figSNS
 MMxx3c84jnd5XZMAinfUg6fnBHhYuc3IT4Ec9bghjkMHldEh26eRUUnjLdEHX7mD0cqpUWJldDw
 EsbEs2Jr+jP45I3K4MN8umWXolZQ1Bq8PmwCj9KzqrLWW6iM0f8M6bvgUA45h+zXvWFo8vntNH/
 Ep1WMirOAHVt6ijzc78LYSP4Ea1wKI6kGPmKAsM6tV9x/VFQaDHFl3G6YE3zeBhs8t/rgoU+5X+
 PIvlnH8k+PhUW/hzjljfyRYmCiXrhqCFUFfd5QwtW8mP+++2ReVjhun+/TOVbp4aLqJrtpJiNbu
 du7iQepxlqyzKUXqmGfxabtcUTjk26ahLmz0W3GOM14VmOhN+c3xeC2w4dYI8P4L1pjlkTjEnpY
 0BsXcvNvVi+GRwMEwfbuTOoKryyLxrznqssKuO8FkrYUDd3/vq8e0dwa1qKAUpEOBr83qRX1pqZ
 ZxKz29xV+pUEFpKczoqpRisB8LXOmcNblNRAeuChyw+v0pp9xij5Cfn3U+I+qYr5n3XzVRaMFY0
 XH9dYOhltT8pQceD1O3qT4dkLGQXYOv4c4R0RWHEFW9fwb31Zyt3JwHQ7e7zE=
X-Received: by 2002:a05:600c:8b63:b0:4bc:3ac7:ad24 with SMTP id
 5b1f17b1804b1-4bda5f5d43fmr45702785e9.19.1797607407167; 
 Fri, 18 Dec 2026 07:23:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb84ef5ae2sm15301224f8f.34.2026.12.18.07.23.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:23:26 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 15:23:25 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1
X-Gerrit-Change-Number: 2446
X-Gerrit-Project: openvpn-rfc
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn-rfc/+/2446?usp=email>
X-Gerrit-Commit: c7eb17e92f1d05311edab1c4ffc68f1f22ec82ba
In-Reply-To: <gerrit.1797606712000.If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1@gerrit.openvpn.net>
References: <gerrit.1797606712000.If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjA2NzEyMDAwLklmMWI2ZTI5MGFhMDU4YmE3ZmMzZWZiNWI5NGFlNDBmNGUyZmNhNWQxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2f04bc3e57eb6aa03203d674175d2b1f2b4d9aba-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xeZny-000000007dK-0Fqt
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
Content-Type: multipart/mixed; boundary="===============5382813621477051274=="
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5382813621477051274==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="24rmGLhOqbs="; charset=UTF-8

--24rmGLhOqbs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Arne Schwabe has uploaded a new patch set (#2)=2E ( https://gerrit=2Eopenvp=
n=2Enet/c/openvpn-rfc/+/2446?usp=3Demail )


Change subject: Add special AU=
TH_FAILED message to indicate missing ACC support
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add special AUTH_FAILED message to in=
dicate missing ACC support

Change-Id: If1b6e290aa058ba7fc3efb5b94ae40f4e2f=
ca5d1
---
M openvpn-wire-protocol=2Exml
1 file changed, 35 insertions(+), 1=
 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn-rfc re=
fs/changes/46/2446/2

diff --git a/openvpn-wire-protocol=2Exml b/openvpn-wi=
re-protocol=2Exml
index 538a192=2E=2E639bf72 100644
--- a/openvpn-wire-prot=
ocol=2Exml
+++ b/openvpn-wire-protocol=2Exml
@@ -1638,6 +1638,7 @@
        =
     <li>bit 11: The client is capable of parsing and receiving the <xref t=
arget=3D"dnsproto">dns</xref> messages pushed option=2E</li>
             <=
li>bit 12: The client is capable of receiving <xref target=3D"pushupdate">P=
USH_UPDATE</xref> message=2E</li>
             <li>bit 13: The client is ca=
pable of receiving and replying to the echo request TLV in the CONTROL_AUX_=
V1 message</li>
+            <li>bit 14: The client is capable of accepting=
 <xref target=3D"authfailed">AUTH_FAILED,ACC</xref> messages=2E</li>
      =
     </ul>
         </t>
         <t>
@@ -2508,6 +2509,8 @@
 
 AUTH_FAILED,=
TEMP[keywords]:message
 AUTH_FAILED,TEMP:message
+
+AUTH_FAILED,ACC[keyword=
s]:message
           </sourcecode>
         </t>
         <t>
@@ -2540,9 +=
2543,40 @@
         </t>
         <t>
           The client will announce t=
he capability of understanding <tt>AUTH_FAILED,TEMP</tt> message by setting=
 the
-          IV_PROTO_AUTH_FAILED_TEMP bit in the IV_PROTO <xref target=
=3D"peerinfo">peerinfo</xref> client variable=2E A client that does not und=
erstand the <tt>AUTH_FAILED,TEMP</tt> message
+          IV_PROTO_AUTH_FAIL=
ED_TEMP bit (bit 8) in the IV_PROTO <xref target=3D"peerinfo">peerinfo</xre=
f> client variable=2E
+          A client that does not understand the <tt>=
AUTH_FAILED,TEMP</tt> message
           will treat this recoverable error =
as a non-recoverable error=2E
+        </t>        
+        <t>
+         =
 The <tt>AUTH_FAILED,ACC</tt> message indicates that the authentication fai=
led because of missing app custom control
+          announcement (via <tt>=
IV_ACC</tt>)=2E If the client supports the requested ACC protocol the clien=
t can take the necessary
+          actions to enable that protocol and the=
n reconnect=2E This might include notifying/asking the user to enable that =
protocol=2E
+          This is for example necessary when the protocol allo=
ws the server to excercise more control over the client like a device
+    =
      posture=2E 
         </t>
+          <t>
+          The keywords of <=
tt>AUTH_FAILED,ACC</tt> are comma separated
+          keys/values=2E Curre=
ntly defined are:
+
+          <ul>
+            <li> <tt>protocol list</tt=
> - The names of the missing procotocols=2E The protocols are seperated by =
spaces=2E </li>
+            <li> <tt>user base64username</tt> - A base64 e=
ncoded username to use like <tt>auth-token-user</tt>=2E</li>
+            <=
li> <tt>pass base64password</tt> - A base64 encoded password to use like a =
<tt>auth-token</tt>=2E</li>
+          </ul>
+          The optional userna=
me and password are to avoid having to do the authentication again, e=2Eg=
=2E when there is external web authentication or multi factor
+          in=
volved and instead have a username and password that the server can use to =
tie a returning client to an already established server state=2E
+         =
 </t>
+          <t>
+          For example a server that might send <tt>AU=
TH_FAILED,ACC[protocol flower power]: This server requires the flower and p=
ower app custom protocol to enable=2E Upgrade your client to Flower power v=
ersion 42 and try again=2E</tt> to indicate
+          that the VPN connect=
ion can currently not succeed and instructs to enable the flower and power =
protocol=2E A client that
+          does not understand this special AUTH_=
FAILED message or does not support the protocols that the server request, s=
hould show
+          the message to the user=2E
+          </t>
+         =
 <t>
+          The client will announce the capability of understanding <t=
t>AUTH_FAILED,ACC</tt> message by setting the
+          IV_PROTO_AUTH_FAIL=
ED_ACC bit (bit 14) in the IV_PROTO <xref target=3D"peerinfo">peerinfo</xre=
f> client variable=2E
+        </t>
+
       </section>
       <section anc=
hor=3D"exitcc" title=3D"EXIT">
         <t>

-- 
To view, visit https://ger=
rit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail
To unsubscribe, or for=
 help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn-rfc
Ger=
rit-Branch: master
Gerrit-Change-Id: If1b6e290aa058ba7fc3efb5b94ae40f4e2fca=
5d1
Gerrit-Change-Number: 2446
Gerrit-PatchSet: 2
Gerrit-Owner: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>

--24rmGLhOqbs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Arne Schwabe <str=
ong>uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail">View Change</a>=
</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;">Add special AUTH_FAILED message to indicate missing ACC s=
upport<br><br>Change-Id: If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1<br>---<b=
r>M openvpn-wire-protocol=2Exml<br>1 file changed, 35 insertions(+), 1 dele=
tion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn-rfc refs/changes/46/2446/2</pre><pre style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;"><span>diff --git a/openvpn-wire-pr=
otocol=2Exml b/openvpn-wire-protocol=2Exml</span><br><span>index 538a192=2E=
=2E639bf72 100644</span><br><span>--- a/openvpn-wire-protocol=2Exml</span><=
br><span>+++ b/openvpn-wire-protocol=2Exml</span><br><span>@@ -1638,6 +1638=
,7 @@</span><br><span>             &lt;li&gt;bit 11: The client is capable =
of parsing and receiving the &lt;xref target=3D&quot;dnsproto&quot;&gt;dns&=
lt;/xref&gt; messages pushed option=2E&lt;/li&gt;</span><br><span>         =
    &lt;li&gt;bit 12: The client is capable of receiving &lt;xref target=3D=
&quot;pushupdate&quot;&gt;PUSH_UPDATE&lt;/xref&gt; message=2E&lt;/li&gt;</s=
pan><br><span>             &lt;li&gt;bit 13: The client is capable of recei=
ving and replying to the echo request TLV in the CONTROL_AUX_V1 message&lt;=
/li&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
&lt;li&gt;bit 14: The client is capable of accepting &lt;xref target=3D&quo=
t;authfailed&quot;&gt;AUTH_FAILED,ACC&lt;/xref&gt; messages=2E&lt;/li&gt;</=
span><br><span>           &lt;/ul&gt;</span><br><span>         &lt;/t&gt;</=
span><br><span>         &lt;t&gt;</span><br><span>@@ -2508,6 +2509,8 @@</sp=
an><br><span> </span><br><span> AUTH_FAILED,TEMP[keywords]:message</span><b=
r><span> AUTH_FAILED,TEMP:message</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+AUTH_=
FAILED,ACC[keywords]:message</span><br><span>           &lt;/sourcecode&gt;=
</span><br><span>         &lt;/t&gt;</span><br><span>         &lt;t&gt;</sp=
an><br><span>@@ -2540,9 +2543,40 @@</span><br><span>         &lt;/t&gt;</sp=
an><br><span>         &lt;t&gt;</span><br><span>           The client will =
announce the capability of understanding &lt;tt&gt;AUTH_FAILED,TEMP&lt;/tt&=
gt; message by setting the</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-          IV_PROTO_AUTH_FAILED_TEMP bit in the IV_PROTO &lt;xref targe=
t=3D&quot;peerinfo&quot;&gt;peerinfo&lt;/xref&gt; client variable=2E A clie=
nt that does not understand the &lt;tt&gt;AUTH_FAILED,TEMP&lt;/tt&gt; messa=
ge</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          IV_PROT=
O_AUTH_FAILED_TEMP bit (bit 8) in the IV_PROTO &lt;xref target=3D&quot;peer=
info&quot;&gt;peerinfo&lt;/xref&gt; client variable=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+          A client that does not underst=
and the &lt;tt&gt;AUTH_FAILED,TEMP&lt;/tt&gt; message</span><br><span>     =
      will treat this recoverable error as a non-recoverable error=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        &lt;/t&gt;       =
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &lt;t&gt;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+          The &lt;tt=
&gt;AUTH_FAILED,ACC&lt;/tt&gt; message indicates that the authentication fa=
iled because of missing app custom control</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+          announcement (via &lt;tt&gt;IV_ACC&lt;/tt&=
gt;)=2E If the client supports the requested ACC protocol the client can ta=
ke the necessary</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
       actions to enable that protocol and then reconnect=2E This might inc=
lude notifying/asking the user to enable that protocol=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+          This is for example necessa=
ry when the protocol allows the server to excercise more control over the c=
lient like a device</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
          posture=2E </span><br><span>         &lt;/t&gt;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+          &lt;t&gt;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+          The keywords of &lt;tt&gt;A=
UTH_FAILED,ACC&lt;/tt&gt; are comma separated</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+          keys/values=2E Currently defined are:</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+          &lt;ul&gt;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            &lt;li&gt; &lt;tt&gt;protoc=
ol list&lt;/tt&gt; - The names of the missing procotocols=2E The protocols =
are seperated by spaces=2E &lt;/li&gt;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            &lt;li&gt; &lt;tt&gt;user base64username&lt;=
/tt&gt; - A base64 encoded username to use like &lt;tt&gt;auth-token-user&l=
t;/tt&gt;=2E&lt;/li&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            &lt;li&gt; &lt;tt&gt;pass base64password&lt;/tt&gt; - A bas=
e64 encoded password to use like a &lt;tt&gt;auth-token&lt;/tt&gt;=2E&lt;/l=
i&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          &lt;=
/ul&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          Th=
e optional username and password are to avoid having to do the authenticati=
on again, e=2Eg=2E when there is external web authentication or multi facto=
r</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          involved=
 and instead have a username and password that the server can use to tie a =
returning client to an already established server state=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+          &lt;/t&gt;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+          &lt;t&gt;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+          For example a server that=
 might send &lt;tt&gt;AUTH_FAILED,ACC[protocol flower power]: This server r=
equires the flower and power app custom protocol to enable=2E Upgrade your =
client to Flower power version 42 and try again=2E&lt;/tt&gt; to indicate</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+          that the VP=
N connection can currently not succeed and instructs to enable the flower a=
nd power protocol=2E A client that</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+          does not understand this special AUTH_FAILED messa=
ge or does not support the protocols that the server request, should show</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+          the message=
 to the user=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
      &lt;/t&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
       &lt;t&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
       The client will announce the capability of understanding &lt;tt&gt;A=
UTH_FAILED,ACC&lt;/tt&gt; message by setting the</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+          IV_PROTO_AUTH_FAILED_ACC bit (bit 14=
) in the IV_PROTO &lt;xref target=3D&quot;peerinfo&quot;&gt;peerinfo&lt;/xr=
ef&gt; client variable=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        &lt;/t&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span>       &lt;/section&gt;</span><br><span>       &lt;se=
ction anchor=3D&quot;exitcc&quot; title=3D&quot;EXIT&quot;&gt;</span><br><s=
pan>         &lt;t&gt;</span><br></pre><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail">change 2446</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Dema=
il"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div st=
yle=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"=
display:none"> Gerrit-Project: openvpn-rfc </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2446 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </d=
iv>

</body></html>
--24rmGLhOqbs=--


--===============5382813621477051274==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5382813621477051274==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5382813621477051274==--

