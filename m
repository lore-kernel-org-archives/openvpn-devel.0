Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532A0606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 19:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hB73Dtvp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UbLhPogU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XV+kyTIG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ML5CKim2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KbdQJhpsvnW2tIo30Kl2RErqhB0UtUPVH67Lsrlts10=; b=hB73DtvprPY1oElpLARwkLJwBJ
	T9o+kPjzM0EPdQ69iQoIWFUyavceQcZtmkGKzUTUWbSyLVqMiGfnU22OFrcB9M4KFOwnlO+T2M1Tg
	4m7Z0/aR6aUcJhfvpw9XIPnDu5m+KwgyP28lZNMpm6tJnMPnlAS8doeKOeDUju/BHTgY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXk9l-000000005r3-05FE;
	Sun, 29 Nov 2026 19:01:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXk9j-000000005iU-2cXk
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:01:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/1n9W1uq+fwc/O7t/u+fYqoS3pIu+J2M+QtKI9V07rY=; b=UbLhPogUG6mhlCkRKu6/uTLJuo
 dFy9+jxbvKjb6xipAPoo1QJl3uIpslsiglWNb/v79Jgck68EXPDT07mP0X5LLO9/FyCOFGH7dmQ43
 gthsTKoy4X4by7bDXTrpwfhgk244ju+o7z3bRGPh5FMb3+I3MvNmHwMPXlQZkJpOalcs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/1n9W1uq+fwc/O7t/u+fYqoS3pIu+J2M+QtKI9V07rY=; b=XV+kyTIG4U1HBmF3MlmRJZZUJa
 hFZPcvuvCRqp+dQtGq2SCLIg8TpFlSo+9zmlskktDGhmUaRRDVrEIya6yEv9Dpg/WIQsfn6/P0BFN
 PzEdiQsy60ees0vZebzm46twKZqjXLEh0+aYb1Jug6pQS44T4BbI45yGXhTMDts/8/4k=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXk9i-000000005xC-2vPA for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:01:47 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so5528258f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 11:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795978900; x=1796583700; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/1n9W1uq+fwc/O7t/u+fYqoS3pIu+J2M+QtKI9V07rY=;
 b=ML5CKim2hOCpQdJHkT0ojET2ziWUqiLYaE7sfMAoM3malyxkkQ6d4XBhhLhNEzepc9
 EA2qW+FmEYXPzwfa8+XdSF3Q0Zqop/i28ny1X+U9K03C4XzRrwF33AOHG0QFqfoJ5v0s
 E3SuVoUL+se5aXu7hy8o7U201L7oK68mpbOkZiLH+IKhzW1xdaD5ylLnnqF4NUBvm7mF
 7KQsxGMkfzor2ZIy4K8XS2UXvfzfAlqyl2UT/KeEzWXg2RECNWWCC7HThRhi8F9O1lm1
 zslLxQEHBecJpOU8fCfF//xOxbceXrpKsCPfZ5TL/7kKjy0Aq2a0uK9FGkTqFDYzB79R
 AHmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795978900; x=1796583700;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/1n9W1uq+fwc/O7t/u+fYqoS3pIu+J2M+QtKI9V07rY=;
 b=snPZE5705igAuxhLTY3a80bJCbvwevvw7sXbvgNiDHHbXlv2yG4ojozM2IL1bJ/1A6
 FCc0vzQ2KqIh/ZmFTLyqetqkwgRGQvp7HJ9AQfqZcEQY29B318JdpvRvGoKTuVRfi7JN
 LB/ytqmwsHYyxwW5an0nZBbxaWbnFzOzDQVroPiOXYOei/iGNkWDcZvXRGrsScFEe9TD
 wiK+Caex/i6IoKG88L1qktuYPXGGdm8oUqA7otuKOSBOn3t1vArDdPRBo0ojCCjy1LmL
 V7K91cnoAyxe2TDu/SUP4LghWlOx0p3j69tcdT1Z2Auou80Tl0hW0JBJ2vRebvkaegrw
 +BRA==
X-Gm-Message-State: APuU4Z8gsWuFVQifu//0BB/dn7riVvYoIQscllHQOKEu8Z+iND+ySaP3
 EPMDnVGZM8pg+nLMREyMfobHtftEa18cDhv6FNGxej+8VoBCssgUUh0dBV4XVALzudlmBtBJVIp
 ckEcLsDUPTuFvIp731loGJUWw5VLvO6imJDDmZg2pw0a1yWzF1F8Sjycldt1RiTjCypEe2tVAXC
 5az0pn3A==
X-Gm-Gg: AZFdTZdYblQrv9/d1bBdrv8oXe9BSEfkr3oKZADFHAKR9j+El1kfo75l2Z6CZ2Zr+78
 8NpkXul8YECKAvagq/CGIRo583tKMhif3k8ZmzzI9J0XkHv/Sa/h4dIcqxK3ZagKW677RvIR2Es
 hwFjsq8yLcPCdzHlTegdqYRbT0O/uXKUx24vsuv6mCc8MN28/uW1cwLwhe8j5BIKA0zXEfD9HS7
 sycG224PhhMThwqPTRfYqc+3ktlpWupbJdXjjvFoExrZ8zBDtHHTF/hKOL51GgTxcAYWKFh0BSK
 UzMqdRTrLv1j4BHiyTqL7Uni7+k1m6+T3zI76kx1rGQ1x5nnmcdAnRQ0VCXA5MsngyEos3AXUmH
 7m+TJIhyTWIZR6I5xo9rCrYZLcLd61IiavOocbm5x+heuGWnQKjfW8GTzgPBrfVJxKrEuxc4WD3
 /wRo0VhvUbUZTzrjT06C0AVltndLtzJwUdmi7VOBDYAM+dxHz4PIIjd89oqNJPh4HAkKcD6f2c4
 akUokp96afjKwnkENUd4qQisKmCi0Sa2zbKMZEa+u0AFuZ3Nn99JSeq2lzf/neDukgZ9bb1d9hV
 7w20VDejCoZoSM5qZMHBtGbA3CcYis5Cec1Z6guP6WSvU3PQ3nS+Rzq/fBBISZ5I5KeBZpj5Jw8
 qwhGcoIyEEkqmKMtGRjMS+lAdMtuycT57XBIZJ+wmrAlXiETTBYGIDa5yMZu6D0mxgIl0mIznQk
 +PEuJFosagkNgy470x
X-Received: by 2002:a05:6000:200f:b0:4b7:6dcb:e906 with SMTP id
 ffacd0b85a97d-4b76dcbea3emr32533098f8f.43.1795978899833; 
 Sun, 29 Nov 2026 11:01:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110d56sm60013069f8f.40.2026.11.29.11.01.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 11:01:39 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 19:01:38 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I056164a3016d62152dfcbd57f75d58534dda8fc8
X-Gerrit-Change-Number: 2113
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2113?usp=email>
X-Gerrit-Commit: 881ad81b30ba2404b5984a03b6d0ec85b8978350
In-Reply-To: <gerrit.1793747232000.I056164a3016d62152dfcbd57f75d58534dda8fc8@gerrit.openvpn.net>
References: <gerrit.1793747232000.I056164a3016d62152dfcbd57f75d58534dda8fc8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNzQ3MjMyMDAwLkkwNTYxNjRhMzAxNmQ2MjE1MmRmY2JkNTdmNzVkNTg1MzRkZGE4ZmM4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <93a00021747febbaeb938fe15a6b77b602c9b789-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXk9i-000000005xC-2vPA
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: report
 error if the pipe cannot be created on start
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3726773483003930772=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3726773483003930772==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="LjEGXTFHoO8="; charset=UTF-8

--LjEGXTFHoO8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Heiko Hund=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2113?usp=
=3Demail )

The following approvals got outdated and were removed:
Code-Rev=
iew+2 by Frank Lichtenheld


Change subject: openvpnserv: report error if t=
he pipe cannot be created on start
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

openvpnserv: report error if the pipe cannot be crea=
ted on start

If the first pipe instance could not be created, the service =
stopped
with exit code 0, e=2Eg=2E when another process already owned the n=
ame=2E

Keep the error code of CreateClientPipeInstance() intact, logging i=
t
before LocalFree() may change it, and use it as the exit code=2E

Change-=
Id: I056164a3016d62152dfcbd57f75d58534dda8fc8
Signed-off-by: Heiko Hund <he=
iko@ist=2Eeigentlich=2Enet>
Acked-by: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2113
Message=
-Id: <20261105134724=2E6621-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Em=
ail-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg40741=2Ehtml
S=
igned-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpnserv/=
interactive=2Ec
1 file changed, 8 insertions(+), 4 deletions(-)


  git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/13/2113/2

diff -=
-git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec
in=
dex e94ece3=2E=2E662b4e6 100644
--- a/src/openvpnserv/interactive=2Ec
+++ b=
/src/openvpnserv/interactive=2Ec
@@ -4048,7 +4048,9 @@
     if (!ConvertStr=
ingSecurityDescriptorToSecurityDescriptor(sddlString, SDDL_REVISION_1, &sd,=

                                                              NULL))
     =
{
-        MsgToEventLog(M_SYSERR, L"ConvertStringSecurityDescriptorToSecur=
ityDescriptor failed=2E");
+        DWORD error =3D
+            MsgToEvent=
Log(M_SYSERR, L"ConvertStringSecurityDescriptorToSecurityDescriptor failed=
=2E");
+        SetLastError(error);
         return INVALID_HANDLE_VALUE;
=
     }
 
@@ -4087,14 +4089,15 @@
                                &sa);
    =
 }
 
-    LocalFree(sd);
-
     if (pipe =3D=3D INVALID_HANDLE_VALUE)
     =
{
-        MsgToEventLog(M_SYSERR, L"Could not create named pipe");
+      =
  DWORD error =3D MsgToEventLog(M_SYSERR, L"Could not create named pipe");
=
+        LocalFree(sd);
+        SetLastError(error);
         return INVAL=
ID_HANDLE_VALUE;
     }
 
+    LocalFree(sd);
     return pipe;
 }
 
@@ -42=
59,6 +4262,7 @@
     pipe =3D CreateClientPipeInstance();
     if (pipe =3D=
=3D INVALID_HANDLE_VALUE)
     {
+        error =3D GetLastError();
       =
  goto out;
     }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2113?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I056164a3016d62152dfcbd57f75d58534dda8fc8
Gerrit-Change-Number: 2113
=
Gerrit-PatchSet: 2
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer:=
 Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>

--LjEGXTFHoO8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Heik=
o Hund=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2113?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">openvpns=
erv: report error if the pipe cannot be created on start<br><br>If the firs=
t pipe instance could not be created, the service stopped<br>with exit code=
 0, e=2Eg=2E when another process already owned the name=2E<br><br>Keep the=
 error code of CreateClientPipeInstance() intact, logging it<br>before Loca=
lFree() may change it, and use it as the exit code=2E<br><br>Change-Id: I05=
6164a3016d62152dfcbd57f75d58534dda8fc8<br>Signed-off-by: Heiko Hund &lt;hei=
ko@ist=2Eeigentlich=2Enet&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lich=
tenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2113<br>Message-Id: &lt;20261105134724=2E6621-1-gert@greenie=2Emuc=2Ede&gt=
;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforg=
e=2Enet/msg40741=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt;<br>---<br>M src/openvpnserv/interactive=2Ec<br>1 file changed, =
8 insertions(+), 4 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D=
"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://g=
errit=2Eopenvpn=2Enet:29418/openvpn refs/changes/13/2113/2</pre><pre style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --=
git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec</sp=
an><br><span>index e94ece3=2E=2E662b4e6 100644</span><br><span>--- a/src/op=
envpnserv/interactive=2Ec</span><br><span>+++ b/src/openvpnserv/interactive=
=2Ec</span><br><span>@@ -4048,7 +4048,9 @@</span><br><span>     if (!Conver=
tStringSecurityDescriptorToSecurityDescriptor(sddlString, SDDL_REVISION_1, =
&amp;sd,</span><br><span>                                                  =
            NULL))</span><br><span>     {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        MsgToEventLog(M_SYSERR, L&quot;ConvertStringSec=
urityDescriptorToSecurityDescriptor failed=2E&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        DWORD error =3D</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            MsgToEventLog(M_SYSERR, L=
&quot;ConvertStringSecurityDescriptorToSecurityDescriptor failed=2E&quot;);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        SetLastErro=
r(error);</span><br><span>         return INVALID_HANDLE_VALUE;</span><br><=
span>     }</span><br><span> </span><br><span>@@ -4087,14 +4089,15 @@</span=
><br><span>                                &amp;sa);</span><br><span>     }=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 LocalFree(sd);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span>     if (pipe =3D=3D INVALID_HANDLE_VALUE)</span><br><span>     =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        MsgToEventLo=
g(M_SYSERR, L&quot;Could not create named pipe&quot;);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        DWORD error =3D MsgToEventLog(M_=
SYSERR, L&quot;Could not create named pipe&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        LocalFree(sd);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        SetLastError(error);</span><br><s=
pan>         return INVALID_HANDLE_VALUE;</span><br><span>     }</span><br>=
<span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    LocalFre=
e(sd);</span><br><span>     return pipe;</span><br><span> }</span><br><span=
> </span><br><span>@@ -4259,6 +4262,7 @@</span><br><span>     pipe =3D Crea=
teClientPipeInstance();</span><br><span>     if (pipe =3D=3D INVALID_HANDLE=
_VALUE)</span><br><span>     {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        error =3D GetLastError();</span><br><span>         goto =
out;</span><br><span>     }</span><br></pre><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2113?usp=3Demail">change 2113</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2113?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I0=
56164a3016d62152dfcbd57f75d58534dda8fc8 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2113 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hund &lt;he=
iko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--LjEGXTFHoO8=--


--===============3726773483003930772==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3726773483003930772==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3726773483003930772==--

