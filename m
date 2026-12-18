Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98645606A32E
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jyUR6XiS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HsoXQNsU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=W8rW3WN7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BW0InxCM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oLpFLJQY6EAqx7JdtEvhYdWLMXtVDORaKje9xILFQKk=; b=jyUR6XiSbvSod9hWv0M/3Xq/bW
	TmKyKaRJxTqb4tLv+VYDeKC1fvSFvsGJpkWC5sv0Msa/Dsg1b5kLX8vRNFB/LSouMCvmvNEz49EzL
	giTbdn57EgUeXimkR9bE4wn2b+iZeCHzILrwoGy2Q9Vjt22yHDFCZQW6H7+1OiddTBAc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeUsQ-000000007JY-1GI4;
	Fri, 18 Dec 2026 10:07:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeUsO-000000007JP-3uWX
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:07:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Hs2bFR2zeMAbdXScMQHL29kBKxHEwBtNK5Vx5ta4mnw=; b=HsoXQNsUcoev3aymevXSq348uo
 bU6jqDXSVPaTSPSXzXvQBkdjDPb+4crvbLdIRM3Vp1uE4L8POCUr/SYrCy6tvtu+g3OLCYypbuRzk
 GxLI4QUvziDCbFdCE1Wk5izEdLV5vrRfnOV9xaO4/x/qg/XTS+k4tQ02O5R8X17UIkcA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Hs2bFR2zeMAbdXScMQHL29kBKxHEwBtNK5Vx5ta4mnw=; b=W8rW3WN7CTS/r/0ghjsRp2Urwf
 WUAMvz7m2tNTdbBvQeEgrUjsOzH4goz7CMllGQtbtluxGzr7tJ4SV2FIemQuoPndKmxVeO+RpFF+8
 PIynJLMWibb2RsuZj/1UPX8fceJi38rlcJt0tsrXy3/3FzxE+o653HwKJCLqwBjCl+XE=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeUsN-00000000111-04nn for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:07:48 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1410117f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 02:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797588460; x=1798193260; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Hs2bFR2zeMAbdXScMQHL29kBKxHEwBtNK5Vx5ta4mnw=;
 b=BW0InxCMC1C8XpFJ+b9VVA9dHZQzaaJ0heOa963ZAtfjxXJwjYTEZwjJz6KM8dUiTx
 7dRtLJUQDTBuPtgz3bQ/7nSqgN/4R40vuvY0C3mP9iSXz/Op7xKtKF3Xsc4YTMyw9I+D
 mdiq4MNoLPUQ3EJ5/xDG3s3PW2yin4aKQ+lF6WJ3agFDai6ibwkOwvOHx5LG7vqBTuSR
 +ZpGAN/bCwBjxWMBbx6g8i77wFojsSesp3M/4g75bnduts0LS1ta0Mz5Yndhsg/d3BLf
 PGgKRAigXYO8mWoxiGNuAUsOrLLcU+PeFNwB41bSIZ3JiiwBVu2MteZiiP3HEDZAllKF
 3avQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797588460; x=1798193260;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Hs2bFR2zeMAbdXScMQHL29kBKxHEwBtNK5Vx5ta4mnw=;
 b=OiT98P882e/APwc6r8eTvVvdYqrQhksIih5gbCCtbun2WazjDJaHAsO8p05HaqEn2k
 rbBISX5r0LxWOyidA2Tt0G32O7PkpofPTGdzJQ6ZF1DVcYkud8mcu4xupYjg+UmgNgjO
 RYHEFhcVxhcilAU+Db1jj3omGZuEg2EWy87X59ZRNetPSnoKY1V1y3dHvg4tK4usRak2
 8zKsAfQQkfh245rAyBlBfR110AbcH4rjMYVss9vloj8J74FwBN8sVeeT/yL+uQ6LFZr8
 VMNGJ8YXlFa+nWXDW8M2ykN02w160uTxIE8Yd3AXmBlydrewjVpJ229ezwCo2GRBbT2y
 /7WQ==
X-Gm-Message-State: AB4q+uHseVIQjx7ZJaU4d+TmlBFqxWLQmt1HvqCeo/h3Vwxj59V9x8k2
 dCjImkjDttLONdKGY+mF35we49VgUbMzYTBJ/98zHG2RYiUtuV7hgdLVYhq7bxfZZNmA124J9i7
 ciWxlsiPwP8XmkzWI2vMAlgfGaLSWs9JIpqUz0Mzw99eluKib0EoaNf1M/NbjIchRCZ3+hTXHsM
 oRjcIzhQ==
X-Gm-Gg: AZFdTZeotxvyxSs3KjFuZO7XvQ1DnRZRk23UPFcYLemGvGKhPELRoB2N5sipwdvzS32
 dyAZFe+mJn7HHiTn/xgHku6/ZNRF25xphaQyb+Bp8hSxRLc4kqXXNvkF1vSaY6M8OI6jWheh6pj
 PFlom7g1Q3/hYPPG5z+V2ynZGl//xRwYZicZ5nZaB+lGhOLqFd5N5Ml79DW2GGDaIpHj7CQo8/y
 8aQ3CPU/Lk/a09JCzJGJTCES2Baj5Mn0B4HE91dpjgcZaTXgfiyDbUomo1IzZ5QTf/ZQVXjDSCC
 LMorgT6k3AsxUX1rN8q2LgUR3uMqToKPrtRVzKF9hSslBxg7CUBcubjaZv88gj164tLN4sVPtHX
 98yZCCMpMsni7GRVp/7zzx9080bX28iaglOUHJV+vnOAVshpVBu0bVTBGCvI87mUEfL+plqE22k
 Vzf4c5UucHvNTa9pq0yPgJCOqL6zIdh0fRCTTgm1UZh2IhA1BTv/KKLXF4/iexDgbJPoBQafFBW
 5zG9jdx7yOxfEhQqOMY78plliObu1L6KgpufPSrFQtLbZIKWwpSwOYAdEQtEFFord5estBKvewj
 dBkCov4n+e81P1/l3N4Skkh//z97g7uO7lZWp5ef5I/X2EP2ar51ewtpZEHMM/WuvP5lvJxOxyu
 HDZdWGGt2zCW8pWpt7g3+oD8UpMwWZgE/L2feG59z+3mvIR6PDbJmZ67WJcYgeL8cVr1ReEfT/q
 5iMFMjAFQQBVULO1MvzWHSGA6ruiExphu83nNpxg==
X-Received: by 2002:a05:6000:2b87:b0:4e4:1237:b0d8 with SMTP id
 ffacd0b85a97d-4ec1fa54bb2mr5903549f8f.31.1797588460181; 
 Fri, 18 Dec 2026 02:07:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm18037025f8f.41.2026.12.18.02.07.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:07:39 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 10:07:38 +0000
To: Max Fillinger <max@max-fillinger.net>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: cdc1b5b24ee691b9a78f45d288fd62a383d6dd47
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4a5195914aa6ded92506cad029196e3b8ea60328-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeUsN-00000000111-04nn
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Check that
 remote-cert-ku is parsed correctly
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 max@max-fillinger.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7836812319911235668=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7836812319911235668==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="oss78zIO9ss="; charset=UTF-8

--oss78zIO9ss=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#6) to the change originally cre=
ated by Max Fillinger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?=
usp=3Demail )

The following approvals got outdated and were removed:
Code-=
Review+2 by R=C4=83zvan Cojocaru


Change subject: Check that remote-cert-k=
u is parsed correctly
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

Check that remote-cert-ku is parsed correctly

If an invalid rem=
ote-cert-ku was specified in the configuration, it
could lead to OpenVPN si=
lently ignoring the option and accepting
remote certificates with any (or n=
o) key usage bits=2E Replace the sscanf
call with strtoul and verify that t=
he value makes sense=2E

Github: OpenVPN/openvpn/issues/1172
Reported-by: L=
iheng Ji <jiliheng0123@gmail=2Ecom>
Change-Id: Ia780b2e1d33d72fe2ff38bca656=
1198d29c8f53d
Signed-off-by: Max Fillinger <max@max-fillinger=2Enet>
Acked-=
by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2416
Message-Id: <20261216065746=2E12487-1-gert@gre=
enie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261216065=
746=2E12487-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
---
M src/openvpn/options=2Ec
1 file changed, 10 insertion=
s(+), 1 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/16/2416/6

diff --git a/src/openvpn/options=2Ec b/src/openvpn=
/options=2Ec
index 05583c6=2E=2Ec8441f1 100644
--- a/src/openvpn/options=2E=
c
+++ b/src/openvpn/options=2Ec
@@ -7399,7 +7399,16 @@
         size_t j;
 =
        for (j =3D 1; j < MAX_PARMS && p[j] !=3D NULL; ++j)
         {
-   =
         sscanf(p[j], "%x", &(options->remote_cert_ku[j - 1]));
+          =
  char *endptr =3D NULL;
+            unsigned long val =3D strtoul(p[j], &=
endptr, 16);
+
+            /* The value should be one byte in hexadecimal=
=2E */
+            if (val =3D=3D 0 || val > 255 || *endptr !=3D '\0')
+  =
          {
+                msg(msglevel, "Invalid remote-cert-ku: \"%s\""=
, p[j]);
+                goto err;
+            }
+            options->re=
mote_cert_ku[j - 1] =3D (unsigned int)val;
         }
         if (j =3D=3D=
 1)
         {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2416?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: n=
ewpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit=
-PatchSet: 6
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-R=
eviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank L=
ichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru =
<razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>

--oss78zIO9ss=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #6</strong> to the change originally created by Max =
Fillinger=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
16?usp=3Demail">View Change</a></p><p>The following approvals got outdated =
and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">Ch=
eck that remote-cert-ku is parsed correctly<br><br>If an invalid remote-cer=
t-ku was specified in the configuration, it<br>could lead to OpenVPN silent=
ly ignoring the option and accepting<br>remote certificates with any (or no=
) key usage bits=2E Replace the sscanf<br>call with strtoul and verify that=
 the value makes sense=2E<br><br>Github: OpenVPN/openvpn/issues/1172<br>Rep=
orted-by: Liheng Ji &lt;jiliheng0123@gmail=2Ecom&gt;<br>Change-Id: Ia780b2e=
1d33d72fe2ff38bca6561198d29c8f53d<br>Signed-off-by: Max Fillinger &lt;max@m=
ax-fillinger=2Enet&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eo=
rg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416<br>Me=
ssage-Id: &lt;20261216065746=2E12487-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: =
https://lore=2Ekernel=2Eorg/openvpn-devel/20261216065746=2E12487-1-gert@gre=
enie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&=
gt;<br>---<br>M src/openvpn/options=2Ec<br>1 file changed, 10 insertions(+)=
, 1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/16/2416/6</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvp=
n/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index 05583c6=2E=2E=
c8441f1 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><spa=
n>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -7399,7 +7399,16 @@</spa=
n><br><span>         size_t j;</span><br><span>         for (j =3D 1; j &lt=
; MAX_PARMS &amp;&amp; p[j] !=3D NULL; ++j)</span><br><span>         {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            sscanf(p[j], &=
quot;%x&quot;, &amp;(options-&gt;remote_cert_ku[j - 1]));</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            char *endptr =3D NULL;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            unsigned l=
ong val =3D strtoul(p[j], &amp;endptr, 16);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            /* The value should be one byte in hexadecimal=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (val =3D=
=3D 0 || val &gt; 255 || *endptr !=3D &#39;\0&#39;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                msg(msglevel, &quot;Invalid rem=
ote-cert-ku: \&quot;%s\&quot;&quot;, p[j]);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                goto err;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            options-&gt;remote_cert_ku[j - 1] =3D (=
unsigned int)val;</span><br><span>         }</span><br><span>         if (j=
 =3D=3D 1)</span><br><span>         {</span><br></pre><p>To view, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">change=
 2416</a>=2E To unsubscribe, or for help writing mail filters, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</=
p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsco=
pe itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link it=
emprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2416 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 6 </div>
<div style=3D"display:none"> Gerrit-Owner: Max Fill=
inger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>

</body></html>
--oss78zIO9ss=--


--===============7836812319911235668==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7836812319911235668==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7836812319911235668==--

