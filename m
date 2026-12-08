Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4EC606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KKcw49ac;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Z7jg5KlJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bjrPZbWh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GJG237tg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BEAdayopg79hwALX5v9FuGTfn5DPMMW4SOwFaPvRzrA=; b=KKcw49acBzpV6dT+pgH8STwA91
	IgKgrgxcRJQbyiQL825YP9wgtD9+r+oz2fdRsYkpwF6tDlpLKROlw72QwYr7rpUBJ9pzm3kPRYpL/
	fDtJ56It90SUfCdTKr2moos7WzTU8gZcOqpTOUqpAMVfviPyuQLi2xmzGTZ3ZgWi520s=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xasoy-000000003CK-2mBS;
	Tue, 08 Dec 2026 10:53:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xasow-000000003CD-49wg
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:53:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j2IqzUXExNocl8xt4i0uPBlDvg6kOI6/JlLM3ekQ/4g=; b=Z7jg5KlJ41PdO11Uf9eTUFjLkb
 6C2ASq2SXgSSckz/4ncGD5fG6QzsFLfAw5ybfXgLlpQs65r6IlTSddl9T7QWETdzrIbWrpeSBIKHI
 11u7OBsPJXtBgxMW1VHjdyUj1EukdzJrg3JcZVVZxeUiLLqPBgdYU0bf4cE0mH8z+EXo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j2IqzUXExNocl8xt4i0uPBlDvg6kOI6/JlLM3ekQ/4g=; b=bjrPZbWh0VZ5Eq5lDDvWL1KM5w
 1OE39e1qdqyQmrf5K2GGpRrvkYm2U1rx3NRHUNXSb3BEhTQUZhK63UyFD/weGsOly9ZcjnMiv9uue
 oIt5+l26fEM4ZCFIx9k72cTsKRk5TpV2sbB63WYoKsR748PB3fjFvXQ3/dyZpst9S40E=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xasov-000000000Bb-0NE3 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:53:18 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso3068664f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 02:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796727190; x=1797331990; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=j2IqzUXExNocl8xt4i0uPBlDvg6kOI6/JlLM3ekQ/4g=;
 b=GJG237tgjMAr+2KoSDT8ijZSCZsw0meVclNMRd0R5+n/E6i+qJk1Ki+xO8clXGDQAn
 qf0fg0MnJ74dLgbdMMS0qD15Zf8bgj6uhBbNqK2M5Ygxlyg9moMR4Xrpyij6BdSpymvE
 S/yqjNAT+jYXA2v+xQp89qxKb513X/HNZH9Bz1tnt7DRcH8YWaNO+sMn/gdEv4qhZNda
 oxVoOpKVlobZhYvqnGNEfgcxp/PA7TZtdPm+nV6Lb/7Jees/PFUzdltu9v4lJ3yeCtnS
 aB8mou8Hl6RIMN4ia6KFTF+Xj4exGYt8jzckZpiiAtB9/JLgLztw6n8GLLPbYJHqInAp
 ZnaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727190; x=1797331990;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=j2IqzUXExNocl8xt4i0uPBlDvg6kOI6/JlLM3ekQ/4g=;
 b=C9OUPqtM6bhNyvnhYjo9Reehn8LLeVRrAshEgNVT+ABDhEdGDHlxMkXoyiPKFx+gVb
 G1Xg5uiC4PF3wvUfuzpNBFf9fFtaPqwXwaR0mMXXLE64y4cwYhSgzYtwr0rShjF5bqnK
 qcRFh4CjDjJ+mg6Pvs38ul1zVNoD6UKZIr/S64j/Npsz/k7u60kK6Nd5l//0tn00Jh2n
 9MLfqd3VIPImURxbIYjSjGRlqAUe0eQFtWivbJsEWCefOZVIPFswb2H5dP1SagOfntY4
 JO0m/f64DwDz2VOxTJkGwdvYMDIsGt7+bqkLyegEiWIAuNhnqWNLhK2dl+V4FhUvOlDJ
 BL2Q==
X-Gm-Message-State: AB4q+uFPCtOeb9cH4xBbT4bf78WXyhFweuHl4ptorvnSIIDGS3uNG0Ks
 WautKAKiItG/4y9KknFi7lG/mwiDjnGeFup1nbnFGWADtI1szrYoTAl0fh576E/GIcVILM2VHoY
 hMePZ1r6y/an0SLRossGvOXtuU9KRpwQXkkGydyrCIcbTvVZCArzaQv9l0rMOza0bxcut
X-Gm-Gg: AZFdTZeV6peAvxOqsxQd4RQvSQ1tUIZWfXZ56B3zPI5Yls06Ej9Y0Ofyi+1fuY1SbUC
 1PYjRzw4YYXH1B8JUj3ZwE0YOdPNS9uSi1AchdBnZrnLI+HtR2BmgS+fPGgb2BaUIG0GH4iQ04R
 1hxxYy2m9PWsuoYgoCuCeqRlPS5AqYde6cdrM870S9tCvEzZX/BSAXAz+IcDpEYB7EWjn1Mb7/0
 Iq+ZPu8d/tPOBKT84fzyz6WO7ShCXk9aaL7y/k8njDm3AvaGkt6MMz9FbeZAai31akzvKM7DL+7
 dqYWx4YW4mg0ffVENAWKo1bAfTt0z78lHJGF7kwiR1C+1/kQaE2uICVbxeFvIldVuRKt38Cz6NW
 +i6Asl1Cklhp7SMPxNDYAi0d5F0ipz7Pe8MMVzU2H/kxxaAT2nld0TLT7qIvWGAkwaihP+LFtNP
 ly98mQGfuyMG/lyDboPPHukzD5t0UhXwgd98zrjq62zew4E+C9LMWuOg92CdE0t40qNiaoejEJ5
 J9dV/qt+zgtNxNl4UoCceJGaqBAmi+6uGqm0WJfhG06SCHIiq2/M0Q3ZiHXL/441Etj/0VCWhrZ
 pcAPsjjhFLlMn/UUGLyoBVWzvGeO0DLmI/sZF68qNIFXM0R8oUL2nKb8tHyHSP61KdFmEQSuTRy
 AwGNJgLKMITAuHU1e9928TKCkmJ5i4sNRjTWMlazrgpOks5B7F4JVgc9ggxwzM1r3r9THz+iQ6V
 PY0WgNOAHMdtictdI=
X-Received: by 2002:a05:6000:184f:b0:48d:f470:6b3e with SMTP id
 ffacd0b85a97d-4d1e8dbd2efmr25889400f8f.13.1796727190371; 
 Tue, 08 Dec 2026 02:53:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8b6fsm31751674f8f.10.2026.12.08.02.53.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:53:10 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 10:53:08 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936
X-Gerrit-Change-Number: 2384
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2384?usp=email>
X-Gerrit-Commit: 1a8be7ed701897b9800893b6515a7b4e0d15d387
In-Reply-To: <gerrit.1796074236000.I494fb8f3c95d2654fc6237631e1b1258b20a0936@gerrit.openvpn.net>
References: <gerrit.1796074236000.I494fb8f3c95d2654fc6237631e1b1258b20a0936@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDc0MjM2MDAwLkk0OTRmYjhmM2M5NWQyNjU0ZmM2MjM3NjMxZTFiMTI1OGIyMGEwOTM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f1cc975f69acfaed230c53ace2df0d01063f2155-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xasov-000000000Bb-0NE3
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: crypto.h: fix
 doxygen warnings for struct key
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6218840961107379800=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6218840961107379800==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="C66oywdhAJY="; charset=UTF-8

--C66oywdhAJY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Heiko Hund=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?usp=
=3Demail )

The following approvals got outdated and were removed:
Code-Rev=
iew+2 by R=C4=83zvan Cojocaru


Change subject: crypto=2Eh: fix doxygen war=
nings for struct key
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

crypto=2Eh: fix doxygen warnings for struct key

The note about the=
 wire format was appended to the @ingroup line, so
doxygen took each of its=
 words for a group name and warned about it=2E
Move the note into its own p=
aragraph=2E

Change-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936
Signed-of=
f-by: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Acked-by: Razvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2384
Message-Id: <20261207212800=2E20858-1-gert@greenie=2Emuc=2Ede>
URL:=
 https://lore=2Ekernel=2Eorg/openvpn-devel/20261207212800=2E20858-1-gert@gr=
eenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
=
M src/openvpn/crypto=2Eh
1 file changed, 4 insertions(+), 2 deletions(-)


=
  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/84/2384/=
2

diff --git a/src/openvpn/crypto=2Eh b/src/openvpn/crypto=2Eh
index f0cac=
de=2E=2E300e9b7 100644
--- a/src/openvpn/crypto=2Eh
+++ b/src/openvpn/crypt=
o=2Eh
@@ -138,8 +138,10 @@
 
 /**
  * Container for unidirectional cipher a=
nd HMAC %key material=2E
- * @ingroup control_processor=2E This is used as =
a wire format/file format
- * key, so it cannot be changed to add fields or=
 change the length of fields
+ * @ingroup control_processor
+ *
+ * This is=
 used as a wire format/file format key, so it cannot be changed
+ * to add =
fields or change the length of fields=2E
  */
 struct key
 {

-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I494fb8f3c95d2654fc6237631e1b=
1258b20a0936
Gerrit-Change-Number: 2384
Gerrit-PatchSet: 2
Gerrit-Owner: He=
iko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>

--C66oywdhAJY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Heik=
o Hund=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">crypt=
o=2Eh: fix doxygen warnings for struct key<br><br>The note about the wire f=
ormat was appended to the @ingroup line, so<br>doxygen took each of its wor=
ds for a group name and warned about it=2E<br>Move the note into its own pa=
ragraph=2E<br><br>Change-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936<br>S=
igned-off-by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt;<br>Acked-by: =
Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2384<br>Message-Id: &lt;20261207212800=2E20858=
-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-=
devel/20261207212800=2E20858-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Ge=
rt Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/crypto=
=2Eh<br>1 file changed, 4 insertions(+), 2 deletions(-)<br><br></pre><pre c=
lass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/84=
/2384/2</pre><pre style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;"><span>diff --git a/src/openvpn/crypto=2Eh b/src/openvpn/crypto=2E=
h</span><br><span>index f0cacde=2E=2E300e9b7 100644</span><br><span>--- a/s=
rc/openvpn/crypto=2Eh</span><br><span>+++ b/src/openvpn/crypto=2Eh</span><b=
r><span>@@ -138,8 +138,10 @@</span><br><span> </span><br><span> /**</span><=
br><span>  * Container for unidirectional cipher and HMAC %key material=2E<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @ingroup control_pr=
ocessor=2E This is used as a wire format/file format</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * key, so it cannot be changed to add fiel=
ds or change the length of fields</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * @ingroup control_processor</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * This is used as a wire format/file format key, so it cannot be ch=
anged</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * to add fiel=
ds or change the length of fields=2E</span><br><span>  */</span><br><span> =
struct key</span><br><span> {</span><br></pre><p>To view, visit <a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?usp=3Demail">change 2384</a=
>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div i=
temscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemp=
rop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
I494fb8f3c95d2654fc6237631e1b1258b20a0936 </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2384 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hund &lt;=
heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--C66oywdhAJY=--


--===============6218840961107379800==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6218840961107379800==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6218840961107379800==--

