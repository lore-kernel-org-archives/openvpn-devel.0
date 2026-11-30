Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B200F606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=A+a3sf6y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VKrtnfK+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Y9LMvEmk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Eda2Rqw5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r9ckEtg4z59DgINJcfG1B4ts7yHzXeom06IEb3R9+ik=; b=A+a3sf6yskpmhXAKopZEA603fn
	uStnMUXf6ZTbhSagbcEjIlInZuBZS7o+6CIYJjRgb+Vyx3eSWU3w/CD+D0MpW2teEgUweHXWiDafw
	cgsycVh8GF/tn9I1k/bzUgGdMgXWqPbQ/YoLuZHbrum1CF0VgQOPzQ4RLsYBZheEqztc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXx44-000000001HE-0yUh;
	Mon, 30 Nov 2026 08:48:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXx43-000000001H6-14NY
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:48:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ThCIMcuKBxq5OQcGGSCQtF9H+p8H04Ix0j+jv4DdSKg=; b=VKrtnfK+zChsjeytGYgfu8ophC
 VxvluSu4/feAKpl/PgCBjpXmNgAoCtNlVuzaX7rN3fz1kixv2Y7JZFRakI3sqQQN7mKJFKYG6DfAI
 CJJ4cNHpVU0cWobACTGpxhcBkSRbLvVEkF1CnxxJhiAe0D9k6892dQozkt7FqevXt+h4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ThCIMcuKBxq5OQcGGSCQtF9H+p8H04Ix0j+jv4DdSKg=; b=Y9LMvEmkgvDq+GGCEOhahe2CsA
 xy+/sV+0c/AmMg/yIRJSlSlDmJDaEy20zvX5V8wMktqjelAECyBL5gmHE0s0IjB7UNKkDhUx46Wls
 mEtSmerfSsYbmm/USwy+PWXyo8tbxGBypKffzohAT4uHgOuY89O78B58huBqbVAcViJ8=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXx41-000000006qj-3Wl7 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:48:47 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso96323415e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 00:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796028519; x=1796633319; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ThCIMcuKBxq5OQcGGSCQtF9H+p8H04Ix0j+jv4DdSKg=;
 b=Eda2Rqw5h0Ui8qYTx9Vp4nwbAlj/q1GrMDp8dLTSh6NamQ0f8R/FYN3Ftj45QqBuwb
 DkbK9xJiUD//AKZpt7euB/T4feQ4tAN9f4ToBUmqD7ZkdlIT0Gn9WZPPPBXhaeU2ru9J
 0yUM/bjIrQE6YLtOu4nLcmUq52eZkaOxYpV4hETuyqPsoHbQvFvqdNKg39z83f8DkqVW
 uudFg5FbcHRqXiaZfpEeDjfH6xHDCBEECqrAfb5pWPv1icddExX2V0W/huQdWS6LzGNR
 JBNoY5YryKa2+Jg/mVH+hxf2+vbigrkDmmS2WvhzHg+8vSk7dM+7wEEDU/X///HIQEgZ
 5NDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028519; x=1796633319;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ThCIMcuKBxq5OQcGGSCQtF9H+p8H04Ix0j+jv4DdSKg=;
 b=I2OTsaZUtQxDIDRKND6TOtG3pLdsSM/zZdlLPRzjlM9Szvs7ll/xLTWpxhXy0EZlH/
 ZcMbgEmdF6/tulw+LpNR/1nHpvRmxYj5RjBOZ5Z0L9au/XVfqwJGoaxEvpBgnvD4bOBc
 fZx7i4LEdJIabs3NpdjSjOjhZt0TjdUUu1JVQMsl5aZQ7rIWKsyWNKgTfgXYk6lzPOaq
 Y7VPzoO9PzIhwSMuXn/OyTe5eWKlP/551UqkBwR+pZcQdMCP30u4/We4wSKRkNc1IviH
 CEhR5/nqwZ4rCl2RuGZX4sqf3ygdgcGBeTNaC/ICC7lsOLRDKeyXZyxnfee7BfsVfun3
 iHaQ==
X-Gm-Message-State: APuU4Z+mhBHHsWucRBa5zQ3Ty06PozNDeYyGhr/k1pxVspMsB9YjUFyZ
 jukdTM0XwATfCmE1cEnHNEDJgi8SVVa8QuMiU4hE5O3S+e8DT2lOMp/HXqdPwH7xTZftlucTtNN
 GaJ1EfFvHdaZjo3/0XlKH2VdO6Y6+Eg+kp5laPIRkxsIuYG2FVBMaV7lFDCT159hBgk06gcnQdo
 xAfLXI+Q==
X-Gm-Gg: AZFdTZdh2kOVdJwMYa+t8k+XVEnJ0cqfk16p8NaGatj+EvksBhHOvLWRkbDO/J7JSB0
 uCgrR1lda6qQIqCupgyTPMK0uqDVS1ext0N1QMaGbQSwujYVI+GRYpW4eShdkr8I4t3X6EMSFUV
 hipa7mHq9wuwQnIejqf6sI2jg6RGzyPXGB6ak0ezI77oRqSMS+YtOsqGQckSvTmL04J8oiaKssM
 TNOXR+x7Z6dfFXLrBd6+55cTKOoj87UeSJKgyNxfXC19ZqokIx2mdRZxXiLjKFwHqo2qlDf+Ljl
 4fyUkyKU+tnb6ZgJNNQfptrSoyhrrpwiminQtQCSqRhlN7f6cgeFolSWDVZlt9AvVvx/v/6R1vp
 mcmQ02bpaqSfh1YCwge877uvsUKfvJjhkQxLqKaj1PeP64wvXh0AF+viDSxhx8oH6l+7S3CH+Vv
 HiHrUt4apYsR7Hjyem/1bHGSIkdq/JuaeR3Vz4oKhWUr1p0c1B83TMtpwPWBQlo4dhfNiDRrzcg
 qdxwrreOrZ36FrHQf/ANMQItOGrXK+tcLRbQzVe+XUIaa2BhlJGPq0z0dI5b7fWHP6VguVv4Jbg
 3lPopTotPJ6LtKNqgGgC4Aj5nulYSWWfzo+Xk1YsS701fLW4/DUu6/6BTXhAbFg4njFpOVE9jDr
 M2fk5Ang4d3OvqGPXahcL2cxg+YwEZamZmGTJ8VqKfXNHxu74vLPjqbRomqC+cZb6QVIsjwuQXC
 MH7pNTmMgFwrVZ4a/SCTyzcwPs2z9IS/cRv2b/
X-Received: by 2002:a05:600c:4585:b0:4a1:c6f5:2450 with SMTP id
 5b1f17b1804b1-4bb8881b8e4mr679013675e9.17.1796028518962; 
 Mon, 30 Nov 2026 00:48:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm62986036f8f.10.2026.11.30.00.48.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:48:38 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 08:48:37 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I1d36996218c3c61f1f16e2c97f922afa66df6b66
X-Gerrit-Change-Number: 2234
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2234?usp=email>
X-Gerrit-Commit: 2e1f13a0cd97ca9a3b7aabc578b5600b7fcfd48a
In-Reply-To: <gerrit.1795207472000.I1d36996218c3c61f1f16e2c97f922afa66df6b66@gerrit.openvpn.net>
References: <gerrit.1795207472000.I1d36996218c3c61f1f16e2c97f922afa66df6b66@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1MjA3NDcyMDAwLkkxZDM2OTk2MjE4YzNjNjFmMWYxNmUyYzk3ZjkyMmFmYTY2ZGY2YjY2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3f5a0a44bed566b246b6ccc9ecf25368ad375a29-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXx41-000000006qj-3Wl7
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1755235442258364849=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1755235442258364849==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1RNkNq1Y8eg="; charset=UTF-8

--1RNkNq1Y8eg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Heiko Hund=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2234?usp=
=3Demail )

The following approvals got outdated and were removed:
Code-Rev=
iew+2 by R=C4=83zvan Cojocaru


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


  git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/34/2234/3

diff --git a/src/openvpn=
serv/interactive=2Ec b/src/openvpnserv/interactive=2Ec
index 3df7ef7=2E=2E5=
133544 100644
--- a/src/openvpnserv/interactive=2Ec
+++ b/src/openvpnserv/i=
nteractive=2Ec
@@ -2229,7 +2229,12 @@
         {
             if (i !=3D 0)=

             {
-                /* Add separator */
+                /* Ad=
d separator, if there is room for more than the terminator */
+            =
    if (s < 2)
+                {
+                    *size =3D 0;
+      =
              return ERROR_MORE_DATA;
+                }
                 *=
pos++ =3D ',';
                 s--;
             }

-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2234?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Ger=
rit-Branch: master
Gerrit-Change-Id: I1d36996218c3c61f1f16e2c97f922afa66df6=
b66
Gerrit-Change-Number: 2234
Gerrit-PatchSet: 3
Gerrit-Owner: Heiko Hund =
<heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--1RNkNq1Y8eg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Heik=
o Hund=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2234?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">openv=
pnserv: check room for the DHCPv6 name server separator<br><br>GetItfDnsSer=
versV6() added a separator between addresses even if only<br>the terminatin=
g zero still fit into the buffer, overwriting it, and<br>relied on inet_nto=
p() failing with a zero size buffer afterwards=2E<br><br>Return ERROR_MORE_=
DATA before adding the separator instead=2E<br><br>Change-Id: I1d36996218c3=
c61f1f16e2c97f922afa66df6b66<br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Ee=
igentlich=2Enet&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&=
gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2234<br>Messa=
ge-Id: &lt;20261122111940=2E31671-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: htt=
ps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg41=
781=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<b=
r>---<br>M src/openvpnserv/interactive=2Ec<br>1 file changed, 6 insertions(=
+), 1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: =
monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvp=
n=2Enet:29418/openvpn refs/changes/34/2234/3</pre><pre style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openv=
pnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec</span><br><span>in=
dex 3df7ef7=2E=2E5133544 100644</span><br><span>--- a/src/openvpnserv/inter=
active=2Ec</span><br><span>+++ b/src/openvpnserv/interactive=2Ec</span><br>=
<span>@@ -2229,7 +2229,12 @@</span><br><span>         {</span><br><span>   =
          if (i !=3D 0)</span><br><span>             {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                /* Add separator */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                /* Add sep=
arator, if there is room for more than the terminator */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                if (s &lt; 2)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                    *size =3D =
0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
   return ERROR_MORE_DATA;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                }</span><br><span>                 *pos++ =3D &#39;,=
&#39;;</span><br><span>                 s--;</span><br><span>             }=
</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2234?usp=3Demail">change 2234</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2234?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: I1d36996218c3c61f1f16e2c97f922a=
fa66df6b66 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2234 <=
/div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"=
display:none"> Gerrit-Owner: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>

</body></html>
--1RNkNq1Y8eg=--


--===============1755235442258364849==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1755235442258364849==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1755235442258364849==--

