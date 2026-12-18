Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD87606A69B
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jEs/7upM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Z5bygKha;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VpNjM1M+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VYwzsRYG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YQXPk6+LsMkJ9ySm0FoJpWrKAMkS6cDj6mt+6ZYyx+U=; b=jEs/7upMgtSzjDtK3XVWU4ammw
	XZ58SXwVRghSe1V+gtj+5UxtH5RNz7MkSBpbI4ErUMmkiHAhsdiU7h6EEc4KbvstxF6OW8OIPkMd1
	ILSc6F7YQJ00gn3MNvRxfVudkyjfx0gsG4tZL0ZKGp6mT3dPEhc0eNZ26zm4zOnnf2JU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeXZw-000000005eT-1aVS;
	Fri, 18 Dec 2026 13:00:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeXZu-000000005eN-3W76
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:00:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mzRebVdG5mAIoNYkEX/KHkvkNKTEuNclnplU4Mp6jVA=; b=Z5bygKhae/ZYbjci6pbtR+nZMY
 21oNFk2/dI82CQjBMB2vKXtm3AhhaEFyx6ynp1BSTEhyMtE/g4HKbPgOAxrUraluOvFZZdxPCEICC
 eUjdwoDPG2pfIA45cTNE3KpTIYQNj4fKbhefyvwAj2n/09YyweLkZN0kLPZiunMEGbdo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mzRebVdG5mAIoNYkEX/KHkvkNKTEuNclnplU4Mp6jVA=; b=VpNjM1M+g9Gj4XUoibxpi7zT8I
 fxOxHyV0BQMYOrUXy77RCW5+oU1Atwakz+HcZzKZbQR6uGQOOQlx7wYbnmsSvfZrErosP+93EuWYu
 zDISdfvdS55ZQXXfjrBWEZKMgd1fn88alzkQZ/I25T1Li+nHmydoHzcPmAc7w1gQlc00=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeXZt-00000000439-1dTZ for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:00:54 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so14123675e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 05:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797598847; x=1798203647; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mzRebVdG5mAIoNYkEX/KHkvkNKTEuNclnplU4Mp6jVA=;
 b=VYwzsRYGvrYvP6Q8leJXBDz4fcFHESTfK6RBB2r65GiKjDISMzCB2PUCHi5YwmCCQk
 HhIXo445/pqNCLlFqqjF449SZDxJ/URfnEEPI+UUdH9z2AeeBdUNmHxouI56wSWcoiTJ
 PdX8YHWTj+55MMVlq/6G43/lZyoaDBfQoSQFVJKWpzewLJNMmZNzcFM9MF9uxpOT+TLG
 sWb0Z5Cpgl3ycOTx7IPXm45ZMRKy2Xf42xWPS9KD4S7hewS9BjiJ6/DDDHNgwZGcMumi
 OpUslMjfyuVmvrw1ZKYxQn/kK8LP/U3Pj3ucNk4b7jNUgMI49nexLr4jriKABIZoyyBj
 iZhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797598847; x=1798203647;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mzRebVdG5mAIoNYkEX/KHkvkNKTEuNclnplU4Mp6jVA=;
 b=EN9BkL/k8tqCIGkSABW+n7O7LXDrz62JWqalE4uoXABCdgm2wvCUoaDRSZeWjMKT/k
 tigKxkP6yvyvfSfkeYykNOALlcdS8cScIJalyHXwQ5F2G4jpI0FwY0SCL6K/+quQB6nw
 SYfnsyMDJ8x3VyNGJTD3QrScr3WI10o6ugnX6+KkfGR+1WfIYb3cIJf9mVL6lSEzQFAW
 xy2AgGKtfVunk2EBAHn9vTjlcnJPk3btpXb3nwvg85Q/rKIXvDDaizPm4BuTCNZxboKo
 RGVHZZzbM5izxdQeoQTuIxRuEcVYlEGhEMmGRg/zizjKBbjK0nJRVpcN8cvh0NIrjV+p
 q0gg==
X-Gm-Message-State: AB4q+uFFfLh86J1wA6cUsDpWSZYSNltk89S51peNTW3jkNqRsTbfzPW8
 VHFjN4WZ+bEfg54wvz20Mzs/2OS2RJlT6r/1aXgL20wSgdtCieqLRf0QaoQtblzvX/7NeN2cU1Y
 slJpJWkOjfFCHEnXmsmBRm6s4c/GVWsJ3yITQzxyY5D8CF4LND7jo6nKaVvgq6hKkCZpk
X-Gm-Gg: AZFdTZc5DuoNYfDKUyr81eHljTIC/YNxikD0HcjsOd12ocvTIJdb9P22rp8JVfXEyaq
 o5gloSDpKaSy2JoehDjhT1WI4OAgmkdG93dL2mqRddN1GsbDZcKpjmJKYtz42+wceiNbTV/0BqU
 9FzvTojmfd69poMob5UYVrvEEhG6aTY9xf4cdGBHyRumD4TdE9r3DUERQq03NYmYVjtzqph/0lD
 fYGkqUe+h+3Ju1B+J/LNPybQqT22Q9LWSZ5QgI6KN0USbmXFiAOaJTdSy2mA8OZ/4VKsvHefCES
 vnzIVgr1SvB4oOYiP+eoGYkqCDaeqaN88P3AmcRDPo609O8oGNS4S3k+RrJxW/QjwxwTNh2skAq
 LF8Iw2pxQl9xakbQHHTwKTItrjqD32m8YNZNuIvcbvHbnr4cRUVHgd4JhqGVuDg5YGJD96NgVOs
 elfml83ADRLmI4rtaVbV/maIShMlp4pNBBnySUxUwRSuQO3RsTUaWLx0/68sj0rjd1rYtK0EyfW
 vurI8TPOkaU9Nrb+VMlrKCW6bcckdvl0vlCHDEJp7dt+RFKFIV8ZxDLstRJoDpCqiJej5EFhuGR
 7+4YvV0zKHyViVytFCnXY7XVgk18bHOPkdp6Qk8FMJOTy81rbrez0lR1caETPT0f7m3TcN/L0da
 M5mqT893qFvVGe3TsIiBSC2wcrHFC044SyYp1XE7I6vNL/s3mF0uFErKNieUVY7RnMZ5kbhmcwg
 5PKcvLh2FxCw0/BRL3IEBHL4dIHZDxVg2KbC5/5Q==
X-Received: by 2002:a05:600c:6383:b0:4bd:8bad:b53a with SMTP id
 5b1f17b1804b1-4bd9df4bb19mr94461585e9.2.1797598845851; 
 Fri, 18 Dec 2026 05:00:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2898sm280404315e9.12.2026.12.18.05.00.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:00:45 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 13:00:43 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Max Fillinger <max@max-fillinger.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d
X-Gerrit-Change-Number: 2436
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2436?usp=email>
X-Gerrit-Commit: c53999410d9d29c009e60e3d4ca1fb85cb92041b
In-Reply-To: <gerrit.1797361513000.Id3ad7f6ca907cbeba30e9f37236f75952c179b2d@gerrit.openvpn.net>
References: <gerrit.1797361513000.Id3ad7f6ca907cbeba30e9f37236f75952c179b2d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYxNTEzMDAwLklkM2FkN2Y2Y2E5MDdjYmViYTMwZTlmMzcyMzZmNzU5NTJjMTc5YjJkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5cc1ff2b1130b3c7975cb863bd6152461b6e2088-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeXZt-00000000439-1dTZ
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: ssl_verify: don't
 leave the password in the env on early plugin return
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
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0505389692476484170=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0505389692476484170==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="WYi4a53IIqI="; charset=UTF-8

--WYi4a53IIqI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2436?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Max Fillinger


Change subject: ssl_verify: don't leave =
the password in the env on early plugin return
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_verify: don't leave the password in =
the env on early plugin return

verify_user_pass_plugin() put the password =
in the session's env set and
then returned early if the auth control files =
could not be created,
without deleting it again=2E Set it only once the plu=
gin is about to be
called=2E

Broken since 3e0fd2b0 ("Don't throw fatal err=
ors from create_temp_file()")=2E

Change-Id: Id3ad7f6ca907cbeba30e9f37236f7=
5952c179b2d
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by=
: Max Fillinger <max@max-fillinger=2Enet>
Gerrit URL: https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2436
Message-Id: <20261216070026=2E12722-1-gert@green=
ie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2E=
sourceforge=2Enet/msg42741=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/openvpn/ssl_verify=2Ec
1 file changed, 3 insertions(=
+), 3 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/36/2436/2

diff --git a/src/openvpn/ssl_verify=2Ec b/src/openv=
pn/ssl_verify=2Ec
index 604d5e7=2E=2E67f384c 100644
--- a/src/openvpn/ssl_v=
erify=2Ec
+++ b/src/openvpn/ssl_verify=2Ec
@@ -1464,9 +1464,6 @@
     int r=
etval =3D OPENVPN_PLUGIN_FUNC_ERROR;
     struct key_state *ks =3D &session=
->key[KS_PRIMARY]; /* primary key */
 
-    /* set password in private env =
space */
-    setenv_str(session->opt->es, "password", up->password);
-
   =
  /* generate filename for deferred auth control file */
     if (!key_stat=
e_gen_auth_control_files(&ks->plugin_auth, session->opt))
     {
@@ -1477,6=
 +1474,9 @@
         return retval;
     }
 
+    /* set password in privat=
e env space */
+    setenv_str(session->opt->es, "password", up->password);=

+
     /* call command */
     retval =3D plugin_call(session->opt->plugin=
s, OPENVPN_PLUGIN_AUTH_USER_PASS_VERIFY, NULL, NULL,
                      =
    session->opt->es);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2436?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Cha=
nge-Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d
Gerrit-Change-Number: 243=
6
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revi=
ewer: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>

--WYi4a53IIqI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2436?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Max Fillinger</p><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">ss=
l_verify: don&#39;t leave the password in the env on early plugin return<br=
><br>verify_user_pass_plugin() put the password in the session&#39;s env se=
t and<br>then returned early if the auth control files could not be created=
,<br>without deleting it again=2E Set it only once the plugin is about to b=
e<br>called=2E<br><br>Broken since 3e0fd2b0 (&quot;Don&#39;t throw fatal er=
rors from create_temp_file()&quot;)=2E<br><br>Change-Id: Id3ad7f6ca907cbeba=
30e9f37236f75952c179b2d<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt;<br>Acked-by: Max Fillinger &lt;max@max-fillinger=2Enet&gt;<br>=
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2436<br>Message-Id: =
&lt;20261216070026=2E12722-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://ww=
w=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42741=2Eh=
tml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<b=
r>M src/openvpn/ssl_verify=2Ec<br>1 file changed, 3 insertions(+), 3 deleti=
ons(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:294=
18/openvpn refs/changes/36/2436/2</pre><pre style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/ssl_veri=
fy=2Ec b/src/openvpn/ssl_verify=2Ec</span><br><span>index 604d5e7=2E=2E67f3=
84c 100644</span><br><span>--- a/src/openvpn/ssl_verify=2Ec</span><br><span=
>+++ b/src/openvpn/ssl_verify=2Ec</span><br><span>@@ -1464,9 +1464,6 @@</sp=
an><br><span>     int retval =3D OPENVPN_PLUGIN_FUNC_ERROR;</span><br><span=
>     struct key_state *ks =3D &amp;session-&gt;key[KS_PRIMARY]; /* primary=
 key */</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    /* set password in private env space */</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    setenv_str(session-&gt;opt-&gt;es, &quot;pass=
word&quot;, up-&gt;password);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-</span><br><span>     /* generate filename for deferred auth contro=
l file */</span><br><span>     if (!key_state_gen_auth_control_files(&amp;k=
s-&gt;plugin_auth, session-&gt;opt))</span><br><span>     {</span><br><span=
>@@ -1477,6 +1474,9 @@</span><br><span>         return retval;</span><br><s=
pan>     }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* set password in private env space */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    setenv_str(session-&gt;opt-&gt;es, &q=
uot;password&quot;, up-&gt;password);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span>     /* call command */</span><br><span>=
     retval =3D plugin_call(session-&gt;opt-&gt;plugins, OPENVPN_PLUGIN_AUT=
H_USER_PASS_VERIFY, NULL, NULL,</span><br><span>                          s=
ession-&gt;opt-&gt;es);</span><br></pre><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2436?usp=3Demail">change 2436</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2436?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:n=
one"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Br=
anch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id3ad7f6=
ca907cbeba30e9f37236f75952c179b2d </div>
<div style=3D"display:none"> Gerri=
t-Change-Number: 2436 </div>
<div style=3D"display:none"> Gerrit-PatchSet: =
2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: Max Fillinger &lt;max@max-fillinger=2Enet&g=
t; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn=
-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--WYi4a53IIqI=--


--===============0505389692476484170==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0505389692476484170==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0505389692476484170==--

