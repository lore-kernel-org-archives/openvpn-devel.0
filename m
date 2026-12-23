Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDE7606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XxhO47uH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NTo02XG8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Nzki07Kw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=er9tGLyg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CGZ9eLMm++MBi0xay6EMEcscYSSHElJeuKTgC+GnT5g=; b=XxhO47uHt1Mg4uGjcY9CcjgzAe
	a0jnHR4QPmriwpPMDvB97hzdPmoNPtq2KWG55gsBVhjyxzb/+xn8bsAL77C51OuQlxOkgncQcOXQn
	jUVMYfzW6QYxcw8h3uDO+evCTzl7uF2kuCfkeY2cOQHzEA1AQqp/NdaebGsSBd4oXePc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKxW-000000007lK-3jOI;
	Wed, 23 Dec 2026 11:56:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgKxH-000000007l5-3XVj
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:56:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vn7AwFzUeGSSl7XYR4KiqBMedjwXLIVqzE/GEtZjWnY=; b=NTo02XG8EnhP7Z7FEMJoLe4+Y1
 n80A6waD9hN5w8BFjhcKU4k3SdIcoLtnRtyLYljZq8laqyioO1WNqsgwCxZQjUzOtFmg+4hWGzbA+
 ouYUzTRB8PMt6o8it//Nmxu30KWCwtG0e8nEz8zH05dwdv8f4bJW2Zvbf6RzdZbN9/+o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vn7AwFzUeGSSl7XYR4KiqBMedjwXLIVqzE/GEtZjWnY=; b=Nzki07KwaBa5XofKDpiS0Kwp3E
 /5IKnBBvfH4QT0lJl7Ft2iEPhR6GmyH+jseOE7mzqc8whwGHCTknuqEGHQ5h/CrA2Kc2N4XpfCWL9
 mPrjD0+FRadv3jNY+5/awXastWa5dlaDdBtERW878mag8lhdHpiZzd8rXBzd7dnj1agI=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgKxD-000000004pN-11Gb for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:56:24 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so1115609f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 03:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798026977; x=1798631777; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Vn7AwFzUeGSSl7XYR4KiqBMedjwXLIVqzE/GEtZjWnY=;
 b=er9tGLygvS7YXlTVqEASADIbYYzqH0xtnKCvz1IMkcvp8zaH9II4kHE/fwZ0tf/px9
 y2FoHK5HTisSHZnIy7wEjc6fjDbzGyyAvbvi5KcU/DRwOE8n1Xx5f5Bdxhesdnpmd6jG
 oOWAKw7iEdB+gaQozYKbeg2tc5KrZsO2qk+UICiRDUoQtVFPNq9aOIo5Dcy0eaM++BDk
 fvioy3f/bg0/rUECSCyw2XS8NtjzCjUse+81byAmYw7tISAB6P2fV82xEPXStA93KJH1
 uUmGtR01jJyOSF64c0Q27EseJN7aT+ech/7vbgO85lk06JttxGJ0LcxLD6cbiHu0c5WH
 YkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026977; x=1798631777;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Vn7AwFzUeGSSl7XYR4KiqBMedjwXLIVqzE/GEtZjWnY=;
 b=lvSDpQHo2tCuNt4hjKwPbbwu/RkBeSeaOpMVR1SP2YmIMmvM2aJcJqaOPa3hLqps3I
 NcmqjcFHlnMobtfKcZ4YMzJGJ61HJZsxEdJQWmiB091H5CARDCMs1TUAQ6jP8aabd+wk
 pTXsUtdEoATztIBrOJSL4b0G3GRUgOsdLeB/HxIjLysTgA5HWfDNhVzP6/gkt0MePHLx
 /J1g+Zxd7H84VqZcFxkFuvvyxF/IarWi4lnLiuPZeRoBbBCknWmugwMiTywzQ8DmpEIG
 Alf5EWNYzVR/YhsSgaWeAIiKC2h4To4aO7RQtmlJAnhD+vydFYwZsalvKPTgQs/DtwMt
 jgQw==
X-Gm-Message-State: AB4q+uHILaeLEqilwWXp0TW72JXQdPk1bijvErvH+mEAdB2kF0GG6mQw
 F71ubJCwc8GybEh8uea77Ak9vslzd8t1DJfe6s9i6EirUFe4TmATb39mICH5TOWLV97chobHu7C
 mrNHewTwOLkTDx6ergSeQ+pwaRdPpv1j7GXuU1eD3Qc7m3yiGn8P5gr4rKfcEgXWd52s1
X-Gm-Gg: AZFdTZc3z/AfFncXvxWxIsZpYFH00FcyWjwma5MF+O3eIqUUt21kqD2Kv1B1CX+SCoW
 89eWnmvPHbgSfb4JJHUUVTOO0G3/RTVL7LFo62EudODKv4p41Yx5mJxGvVVl4f6tt1tZBjFlGpP
 4+6FfvI0d+kvRW8f8kyJdTQsEcn1Yl0aOcsOqkoYlTZ8xSHHZeEvlsDtpSdDTs5fXauJNH1Uru+
 hnOdwq+zDrI4gOf5OwrcOp6EjZwfmsTmzvmfI/j7PR3jVVsaXnucsCpJ4ZB7mqFtqh8DY8j8nTp
 M7aZ3iHaPkR2U7AyPpY3gux1Pt1bCigrgmwwwa3/pmmzxbN8aYmGUpnH3mGgDczaTwCQeL7WZIC
 1cJvHn+b6YEOn0VUO1Yi3os3QyLWsrRlZIb9LpfLEYzUxcoVQ51mW+gaSpPNGnRo/o9HOBER3KS
 0RICkprjo4Eddql8TZfNuC0asRQoc1pWJx1WfEgRfgSGgJOz6Kz0y5szuBlvavYWf5YmA95gwkn
 Lg9WwQtI44kX0TYZRBPWjaKdwhzQj2hJc3cmGNzfTri3+oS4L9dDV7VprUXdkUQyUFeUwYeIsSE
 c7THC1RVKR0iQ2TQAOD7DC1CpAS2yO/wCxZdLMDOoM6rvzal369i4IOmQ/O9ROh7Pgx2aWWKZLj
 I8JzeLr0rXQFTvtK+uwdijZH/ueoR79X3mem5WrU6UF2bUezARaYzbPCimKM1iCIzueYVhYS6MT
 14byXakL1N6TmidyMxNKhJYexZx8VoE/RzxU/Y9A==
X-Received: by 2002:adf:e00d:0:20b0:4ef:e29:3977 with SMTP id
 ffacd0b85a97d-4effb7b54c3mr7691874f8f.4.1798026976536; 
 Wed, 23 Dec 2026 03:56:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efbba2373fsm23110962f8f.27.2026.12.23.03.56.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:56:16 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 11:56:15 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c
X-Gerrit-Change-Number: 2458
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2458?usp=email>
X-Gerrit-Commit: 8208da49ac1b412ec65d918dd669543ed12b95b3
In-Reply-To: <gerrit.1797874601000.I305e09ceb8fe4727638b39e20cc738aa23f2f43c@gerrit.openvpn.net>
References: <gerrit.1797874601000.I305e09ceb8fe4727638b39e20cc738aa23f2f43c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkkzMDVlMDljZWI4ZmU0NzI3NjM4YjM5ZTIwY2M3MzhhYTIzZjJmNDNjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a190b58e8966c907a14831a97f62c2dcc350c49b-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgKxD-000000004pN-11Gb
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: Do not
 pretend getpeername returns a socket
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2644188462816693818=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2644188462816693818==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zSvBz9gZD9E="; charset=UTF-8

--zSvBz9gZD9E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
458?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: socket: Do not prete=
nd getpeername returns a socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

socket: Do not pretend getpeername returns a socket

ge=
tpeername only returns a success indicator=2E
This still seems to work by a=
ccident, but is
definitely wrong=2E Found due to the sign-conversion
warnin=
g this causes on Windows=2E

Change-Id: I305e09ceb8fe4727638b39e20cc738aa23=
f2f43c
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by:=
 Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2458
Message-Id: <20261222220610=2E26181-1-gert@greeni=
e=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261222220610=
=2E26181-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greeni=
e=2Emuc=2Ede>
---
M src/openvpn/socket=2Ec
1 file changed, 4 insertions(+),=
 6 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn ref=
s/changes/58/2458/3

diff --git a/src/openvpn/socket=2Ec b/src/openvpn/sock=
et=2Ec
index 27b4236=2E=2Ec579788 100644
--- a/src/openvpn/socket=2Ec
+++ b=
/src/openvpn/socket=2Ec
@@ -471,15 +471,13 @@
      */
     socklen_t remot=
e_len_af =3D af_addr_size(act->dest=2Eaddr=2Esa=2Esa_family);
     socklen_=
t remote_len =3D sizeof(act->dest=2Eaddr);
-    socket_descriptor_t new_sd;=

+    socket_descriptor_t new_sd =3D SOCKET_UNDEFINED;
 
     CLEAR(*act);
=
 
     if (nowait)
     {
-        new_sd =3D getpeername(sd, &act->dest=2E=
addr=2Esa, &remote_len);
-
-        if (!socket_defined(new_sd))
+        i=
f (getpeername(sd, &act->dest=2Eaddr=2Esa, &remote_len) !=3D 0)
         {
=
             msg(D_LINK_ERRORS | M_ERRNO, "TCP: getpeername() failed");
   =
      }
@@ -503,14 +501,14 @@
         ++foo;
         if (foo & 1)
       =
  {
-            new_sd =3D -1;
+            new_sd =3D SOCKET_UNDEFINED;
 =
        }
     }
 #endif
 
     if (!socket_defined(new_sd))
     {
-      =
  msg(D_LINK_ERRORS | M_ERRNO, "TCP: accept(%d) failed", (int)sd);
+       =
 msg(D_LINK_ERRORS | M_ERRNO, "TCP: accept(" SOCKET_PRINTF ") failed", sd);=

     }
     /* only valid if we have remote_len_af!=3D0 */
     else if (r=
emote_len_af && remote_len !=3D remote_len_af)

-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-B=
ranch: master
Gerrit-Change-Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c
G=
errit-Change-Number: 2458
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
G=
errit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--zSvBz9gZD9E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2458?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">socket: Do not pretend getpeername returns a socket<br><br>getpeername =
only returns a success indicator=2E<br>This still seems to work by accident=
, but is<br>definitely wrong=2E Found due to the sign-conversion<br>warning=
 this causes on Windows=2E<br><br>Change-Id: I305e09ceb8fe4727638b39e20cc73=
8aa23f2f43c<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom=
&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit U=
RL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458<br>Message-Id: &lt;2026=
1222220610=2E26181-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Eker=
nel=2Eorg/openvpn-devel/20261222220610=2E26181-1-gert@greenie=2Emuc=2Ede<br=
>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M sr=
c/openvpn/socket=2Ec<br>1 file changed, 4 insertions(+), 6 deletions(-)<br>=
<br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/58/2458/3</pre><pre style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;"><span>diff --git a/src/openvpn/socket=2Ec b/src/o=
penvpn/socket=2Ec</span><br><span>index 27b4236=2E=2Ec579788 100644</span><=
br><span>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/soc=
ket=2Ec</span><br><span>@@ -471,15 +471,13 @@</span><br><span>      */</spa=
n><br><span>     socklen_t remote_len_af =3D af_addr_size(act-&gt;dest=2Ead=
dr=2Esa=2Esa_family);</span><br><span>     socklen_t remote_len =3D sizeof(=
act-&gt;dest=2Eaddr);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    socket_descriptor_t new_sd;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    socket_descriptor_t new_sd =3D SOCKET_UNDEFINED;</span><br>=
<span> </span><br><span>     CLEAR(*act);</span><br><span> </span><br><span=
>     if (nowait)</span><br><span>     {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        new_sd =3D getpeername(sd, &amp;act-&gt;dest=2Ea=
ddr=2Esa, &amp;remote_len);</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!so=
cket_defined(new_sd))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        if (getpeername(sd, &amp;act-&gt;dest=2Eaddr=2Esa, &amp;remote_le=
n) !=3D 0)</span><br><span>         {</span><br><span>             msg(D_LI=
NK_ERRORS | M_ERRNO, &quot;TCP: getpeername() failed&quot;);</span><br><spa=
n>         }</span><br><span>@@ -503,14 +501,14 @@</span><br><span>        =
 ++foo;</span><br><span>         if (foo &amp; 1)</span><br><span>         =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            new_sd =
=3D -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
new_sd =3D SOCKET_UNDEFINED;</span><br><span>         }</span><br><span>   =
  }</span><br><span> #endif</span><br><span> </span><br><span>     if (!soc=
ket_defined(new_sd))</span><br><span>     {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        msg(D_LINK_ERRORS | M_ERRNO, &quot;TCP: accep=
t(%d) failed&quot;, (int)sd);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        msg(D_LINK_ERRORS | M_ERRNO, &quot;TCP: accept(&quot; SOC=
KET_PRINTF &quot;) failed&quot;, sd);</span><br><span>     }</span><br><spa=
n>     /* only valid if we have remote_len_af!=3D0 */</span><br><span>     =
else if (remote_len_af &amp;&amp; remote_len !=3D remote_len_af)</span><br>=
</pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2458?usp=3Demail">change 2458</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2458?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2458 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--zSvBz9gZD9E=--


--===============2644188462816693818==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2644188462816693818==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2644188462816693818==--

