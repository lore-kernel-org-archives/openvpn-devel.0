Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2AB606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PxpCrc14;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PoJkLMF8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jxen/4ko;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VbXy2rdm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=Eodx0nnGJGwromHyAs5xBgUZgSByIMbeyalOXqbF54o=; b=PxpCrc143oPDR8rh7kGLpBapzZ
	6UMJBheR1rjcmqJwre8wiLFRA5SnXV6gl7xS4LxBCJY6XWvBeSn5yWjCmmbY3gtEo7OQjGbFWAVIS
	6shGttiwx7ehg/EzBM8XLMhfyKx5oFs8KZ5Z728hSWqzBK01Qa2VrmSqtAC1HDy4ixLs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgwzC-000000008FS-0y87;
	Fri, 25 Dec 2026 04:32:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgwz9-000000008FI-3rpZ
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 04:32:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h+Al+3MFRPNscQbK/cmdGCf3ts+gp5pHQqfXG9iStdk=; b=PoJkLMF8HNp0P11kfTAY11HamS
 4QukccDecrDJZITjK9bOE9OU/sNs7SJE95JUj31j312NO7U7tzg0L5fnbI/vZfth1yEIadS2Fi2cr
 De7nnovQl4Yn8VPeM+jiFE0b3tKrGQWoHzI4YMvT/lSpjHnkOitp/cTsKPZQ3B4u3Xwk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h+Al+3MFRPNscQbK/cmdGCf3ts+gp5pHQqfXG9iStdk=; b=jxen/4koiSffSxuQSnAFNoPmj/
 2FcT4v9R3/JjqyXq8hxsKnG+pJD+KZBVCXhnlnQU2iMr6UBRK/bz0kKdlDfuOyVpYg/6rRy65TSnK
 X2F10vuFXP9wE1owFOXOrI8LAORmtR2WSc/azot2X7L5gFB0QrSqpvs55P3pC0O8fLC8=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgwz8-000000003gY-3rBl for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 04:32:55 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso2923760f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 20:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798173168; x=1798777968; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=h+Al+3MFRPNscQbK/cmdGCf3ts+gp5pHQqfXG9iStdk=;
 b=VbXy2rdmqNVSYE00C8pPJdhbhspKrnHYbU20Xt5b5Ma6ViMbSP4BeYoJN7a0QDBfro
 YjoAwYL3P3A/4Za4ivwYc4xWSfCnhGxNmypk4poOITglkz//Zt2NYQpBdca2NmSF5dyd
 Tfx5d0It64gSZBxi7Xnq122kPhBNL9/B4izNAdaMU5sh/u+yGYcPjbymEdmMcoMm9wGC
 8Qe4Ha3bJ2M8JM5nJrlz1R32UZhGPn5wktX80fNgsp+Wz90wzCGND2/R0s3V4JQIehv/
 AzdNL955Uq+3z6rjS6qk9JWwFAaEJCqzWJ9jwMN6Js8DXJwo5AE+gQp+pG5cqPxPKE8S
 JC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798173168; x=1798777968;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h+Al+3MFRPNscQbK/cmdGCf3ts+gp5pHQqfXG9iStdk=;
 b=fyFFDqXDHV1a5pBW4D/z3AXeVoUDhu2Inn1jsLMNsYF7PRsh2fHmhmXy8Ny0RNRmj4
 aG0V+qMNqxDFfHeORI1U52YeCrs1CQs/ya30qM75roYkqQx+b00iZaa16qJEzK340uFi
 s6M1e4rzVeTCdpfN4xqOI8gxAiDz89VT0xnTG4IT00Pb0wriNMKZJaNYomo1fA0aJCRZ
 XN/RTKa4Bpgvf5Djyg5O+fyvJ5h9UvVIRS4zScett+6K2nfHL2d3cU7fah4mcqIvzCxq
 9/HXdY4v3k53oXzjfOJ0GCuUZOfO1mzjdGgeO203Ica24XbrKhkB496sU66hlOZWSqBG
 12tA==
X-Gm-Message-State: AB4q+uFk4l+iFCYqOG/Xo4WvE7NVMI3R0dmwDeqsKV59z2U/0QkJlhQr
 kjzOuZzY/QBmf2SAS/RbTHDLHXY/OciYGWHsctOzgKanDDh2poSdwvI14awz4su7eadj24J6/zq
 hVXOJCZK1OfeH9WCbNIIiQeyTqdbXDA+2sJRhjKUCObRRAZSjLJ2axgR91bVE2TsmsnsZh+2bUj
 TRCCgb1g==
X-Gm-Gg: AZFdTZdqIarxTaVt80pRZ6HDQe0HSD1UaKRdFoH611vEkSQBy6SCq7FOr7QC9kN6mLQ
 NQYdKMgOZU8S/jGQWbcJ6esv1eUwlvIXg6G8joDqzkt+CfaIfUTT0453nbw1nXVBDQ4hbso6F3U
 MDYroNHt9m9ArLWCxGheZnqF7PDHSgymu4rLA+AdEJ9gQm+BsnN0lPSDMroGGt/3HnpKDR2txeD
 6dmWXzvfACCNL2cG2z7BSm88wJFDb9i7CFKNRdHTNYLWcsUmqpcdD4KJ4GxQPHs2j797rE7lheo
 HWlvtQzSDQIX/6Y0VbBPms7+dO/fjubJF+3XA+uo8vaeGz7Nq29ijnkPWDHi+suGRWweGSsqPk9
 PfEZPrfduTJ8DXOTEEAFXVSPPAKQQJS8MYVcwO+F82N57UFCRmh/ygNKxD2kBesVfMB1602n5l3
 QNXq2uf5XfDuT8XaHf94KekQE06gM5bpB9sCkSAw6RY5ycf+kcWV92Tzg9cIhVBSQIzNOwsoFtp
 7tZH75rLOIyvzAXY0xuxc9LIAShD9qdS+tDkbqiqnlCWNtAqQG+rI/WVuQrVRl6a7XvxOtO82IR
 e1/t249c8n2NciB+o79TkxUJWLWHBHUXFkPeZgPt3qxyudEy3r24CN4Ui097E0V8Wu3awiL5Iub
 HP6axtyvLGYJC+IJrFDQeJC/2eU5I2l79t/b0PRO2ZrzAKhgtwN11Am9NQ8YUw9yVSiDvo9DMui
 EsthtMLpJLsm7d+QgbXcSsgp2qD7XQWqCpy7rymY4=
X-Received: by 2002:a5d:64c6:0:b0:4f1:5a9b:4016 with SMTP id
 ffacd0b85a97d-4f15a9b433bmr667676f8f.4.1798173168189; 
 Thu, 24 Dec 2026 20:32:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa439c8b8sm38456830f8f.19.2026.12.24.20.32.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 20:32:47 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 04:32:47 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9a4395488e34f8b2410a370335ff05671bc9608f
X-Gerrit-Change-Number: 2475
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2475?usp=email>
X-Gerrit-Commit: 3446cbb8e32143f38bce952ad2b6266531883ea8
References: <gerrit.1798173165000.I9a4395488e34f8b2410a370335ff05671bc9608f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTczMTY1MDAwLkk5YTQzOTU0ODhlMzRmOGIyNDEwYTM3MDMzNWZmMDU2NzFiYzk2MDhmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <12f53e38ae928105c13dd6c0be1972210f1bcea8-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgwz8-000000003gY-3rBl
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: options: constrain
 a pushed --peer-id to the valid range
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7257341161226225731=="
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7257341161226225731==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="b83QpPc1Jq8="; charset=UTF-8

--b83QpPc1Jq8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2475?usp=3Demail

to review the following change=2E
=


Change subject: options: constrain a pushed --peer-id to the valid range
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options: cons=
train a pushed --peer-id to the valid range

--peer-id only ever comes from=
 a server push, the command line and the
config file are turned down by VER=
IFY_PERMISSION()=2E  The pushed string
was taken with atoi_warn(), which ha=
s no range check: a string that does
not parse ("abc", "12x") becomes 0 and=
 still sets use_peer_id, and
negative values or values of MAX_PEER_ID and a=
bove are stored in the
uint32_t peer_id and handed to tx_peer_id/rx_peer_id=
 by
do_deferred_options()=2E  tls_prepend_opcode_v2() then masks the value
=
with 0xFFFFFF when it writes the P_DATA_V2 header, so the client tags
its d=
ata packets with a peer-id the server never assigned: "abc" goes
out as 0x0=
00000, "-16777215" as 0x000001 and "-1" as 0xffffff, which a
server reads a=
s "peer-id disabled"=2E  do_deferred_options() meanwhile
derives datav2_ena=
bled from tx_peer_id < MAX_PEER_ID, so for those
values the epoch data chec=
k looks at a state the client does not use on
the wire=2E

Measured on the =
pushed string with the parser from options_util=2Ec, then
stored and masked=
 the way options=2Ec, init=2Ec and ssl=2Ec do:

  "abc"        atoi_warn 0 =
         -> peer_id 0x00000000, wire 0x000000
  "-1"         atoi_warn -1  =
       -> peer_id 0xffffffff, wire 0xffffff
  "-16777215"  atoi_warn -16777=
215  -> peer_id 0xff000001, wire 0x000001
  "16777216"   atoi_warn 16777216=
   -> peer_id 0x01000000, wire 0x000000

Accept only what a server can assi=
gn, 0 to MAX_PEER_ID - 1, which is the
bound --max-clients already uses, an=
d turn anything else down=2E

Change-Id: I9a4395488e34f8b2410a370335ff05671=
bc9608f
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Assisted-by: Claud=
e Code:claude-opus-5-5
---
M src/openvpn/options=2Ec
1 file changed, 4 inse=
rtions(+), 1 deletion(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/75/2475/1

diff --git a/src/openvpn/options=2Ec b/src/o=
penvpn/options=2Ec
index 68d8062=2E=2E0bba803 100644
--- a/src/openvpn/opti=
ons=2Ec
+++ b/src/openvpn/options=2Ec
@@ -7736,8 +7736,11 @@
     else if (=
streq(p[0], "peer-id") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(=
OPT_P_PEER_ID);
+        if (!atoi_constrained(p[1], (int *)&options->peer_=
id, p[0], 0, MAX_PEER_ID - 1, msglevel))
+        {
+            goto err;
=
+        }
         options->use_peer_id =3D true;
-        options->peer_i=
d =3D atoi_warn(p[1], msglevel);
     }
     else if (streq(p[0], "keying-m=
aterial-exporter") && p[1] && p[2])
     {

-- 
To view, visit https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2475?usp=3Demail
To unsubscribe, or for help=
 writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch:=
 master
Gerrit-Change-Id: I9a4395488e34f8b2410a370335ff05671bc9608f
Gerrit-=
Change-Number: 2475
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@g=
mail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--b83QpPc1Jq8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2475?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">options: constrain a pushed --peer-id to the valid range<br><br>-=
-peer-id only ever comes from a server push, the command line and the<br>co=
nfig file are turned down by VERIFY_PERMISSION()=2E  The pushed string<br>w=
as taken with atoi_warn(), which has no range check: a string that does<br>=
not parse (&quot;abc&quot;, &quot;12x&quot;) becomes 0 and still sets use_p=
eer_id, and<br>negative values or values of MAX_PEER_ID and above are store=
d in the<br>uint32_t peer_id and handed to tx_peer_id/rx_peer_id by<br>do_d=
eferred_options()=2E  tls_prepend_opcode_v2() then masks the value<br>with =
0xFFFFFF when it writes the P_DATA_V2 header, so the client tags<br>its dat=
a packets with a peer-id the server never assigned: &quot;abc&quot; goes<br=
>out as 0x000000, &quot;-16777215&quot; as 0x000001 and &quot;-1&quot; as 0=
xffffff, which a<br>server reads as &quot;peer-id disabled&quot;=2E  do_def=
erred_options() meanwhile<br>derives datav2_enabled from tx_peer_id &lt; MA=
X_PEER_ID, so for those<br>values the epoch data check looks at a state the=
 client does not use on<br>the wire=2E<br><br>Measured on the pushed string=
 with the parser from options_util=2Ec, then<br>stored and masked the way o=
ptions=2Ec, init=2Ec and ssl=2Ec do:<br><br>  &quot;abc&quot;        atoi_w=
arn 0          -&gt; peer_id 0x00000000, wire 0x000000<br>  &quot;-1&quot; =
        atoi_warn -1         -&gt; peer_id 0xffffffff, wire 0xffffff<br>  &=
quot;-16777215&quot;  atoi_warn -16777215  -&gt; peer_id 0xff000001, wire 0=
x000001<br>  &quot;16777216&quot;   atoi_warn 16777216   -&gt; peer_id 0x01=
000000, wire 0x000000<br><br>Accept only what a server can assign, 0 to MAX=
_PEER_ID - 1, which is the<br>bound --max-clients already uses, and turn an=
ything else down=2E<br><br>Change-Id: I9a4395488e34f8b2410a370335ff05671bc9=
608f<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Assisted-=
by: Claude Code:claude-opus-5-5<br>---<br>M src/openvpn/options=2Ec<br>1 fi=
le changed, 4 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/75/2475/1</pre>=
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><sp=
an>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br=
><span>index 68d8062=2E=2E0bba803 100644</span><br><span>--- a/src/openvpn/=
options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@=
@ -7736,8 +7736,11 @@</span><br><span>     else if (streq(p[0], &quot;peer-=
id&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><b=
r><span>         VERIFY_PERMISSION(OPT_P_PEER_ID);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (!atoi_constrained(p[1], (int *)&=
amp;options-&gt;peer_id, p[0], 0, MAX_PEER_ID - 1, msglevel))</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            goto err;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span>         opti=
ons-&gt;use_peer_id =3D true;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        options-&gt;peer_id =3D atoi_warn(p[1], msglevel);</span><b=
r><span>     }</span><br><span>     else if (streq(p[0], &quot;keying-mater=
ial-exporter&quot;) &amp;&amp; p[1] &amp;&amp; p[2])</span><br><span>     {=
</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2475?usp=3Demail">change 2475</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2475?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: ope=
nvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div =
style=3D"display:none"> Gerrit-Change-Id: I9a4395488e34f8b2410a370335ff0567=
1bc9608f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2475 </d=
iv>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"di=
splay:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>

</body></html>
--b83QpPc1Jq8=--


--===============7257341161226225731==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7257341161226225731==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7257341161226225731==--

