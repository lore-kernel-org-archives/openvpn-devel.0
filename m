Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C105606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Nvt2bovJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VpC9QGoV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HDImBoww;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ItlpgzqR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=XConQ81qu0oHpuh8w42WH9TZV15+LG4K7j8WR0DcQDE=; b=Nvt2bovJg/IsXcq96/yCtqFgzj
	8djSPSi89x8reIucihDCXmJdWUjSsPpSqtOhQZs9hmSl1rxqU+a9oF+fFQC1Tg1ntnrOeFFb7EsSy
	/vCq16fTafXJzJHpSgLl8pLdqtniYyv3exoEdb6psOfbam1FFFmzq529ra27ZdNv7MDA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQte-000000007XQ-2b4C;
	Sat, 26 Dec 2026 12:29:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQtc-000000007XJ-3Yk4
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:29:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yhjnjqtVoP9Qf3CADYcJgRxniK7prRv2cMjptMJxndU=; b=VpC9QGoVr3gs0bKRsd14xSuIWb
 KsS5hOmTiu+RiQGAFwWuppFazhpEjqcOdIC84Ow9CjZj1ipB3j5ilPRTg7MfDMxY+WnHrBmGRfyLQ
 M6td7E5zVuMbnVJCi5aesjT7bWRbZYbQmQOtu8HWX/xj3G7UTYe8rpjrqmL06ovG/3ug=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yhjnjqtVoP9Qf3CADYcJgRxniK7prRv2cMjptMJxndU=; b=HDImBowwYJVLIvvERhaEBPkA0m
 M7kv3YcYV+kJvk78zHn5FX9/Bf8VK6FW04miirxbnoEM8YFKxXW7xfXJJBs/MAPPezoAyH3b9ah7d
 VOBg70Ir+KKA78z48NfYokGcNZUMvh1rZWJ1rqC/fU9MtQ2TrRXixutFnHQEbAR4JONo=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQtc-000000006cu-0iGV for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:29:12 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so29342995e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288145; x=1798892945; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yhjnjqtVoP9Qf3CADYcJgRxniK7prRv2cMjptMJxndU=;
 b=ItlpgzqRzfV/FBb51+wjvuIxwOPK3TcpOC1rj3UhXiOfhIM/Kc2GpYUSpRfUZbJ7c0
 UxIZTl5eRpemjoHhfYG8jeUqIvq7ySNRbtWkeDX9aQoCdonaf6E5HQJoxQ8W3JiNXIHD
 wcSCpJoMrNV5l/TxbyYOL1bbKaS3trzaB9tQ9LZsk9VAHC0ar/T6IjIaAucTFmr82JQ9
 nzZVfs2eF18rsn+uW3VUqGtMcwoPlURVB8ft/VqldMbRQePsH384ZPc2Gh6km6DtstKJ
 x92q7/ZPEChIAAaYXW9x9hS7otCyv7VqaDdMngVGVLgcBF0ONtfx8qDgosPOlHxw+kVa
 xkIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288145; x=1798892945;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yhjnjqtVoP9Qf3CADYcJgRxniK7prRv2cMjptMJxndU=;
 b=Z9g1ToSjB2MdCRotBKrB9EPzmncEFfa4nq2eqDWPF0zLO2Dnsa68COYlb037t8MrRQ
 F6dDiwq9Utnwl/QNhR5EHle8nunVPRzyLiTIgH0fXuyw17vYmMHZfEoMEn/BybLNVOiN
 iQQVRf5tAqIgnW6arv6uWDg4dzAguLsjSZXkAub14on8EqPPoImvRmprK4uPk1vLTS7Q
 txml4KNlrcWOi1l+oXOyTSsQqQ79NPZFKBbMOKuQHZkLyWx5MLqq9PUpAOTyK3OT+MMT
 BwRCuW1somiuuZArLUHRzSKjDqVYgRr95FmwO9wQ0isQ0ha3eShuI8iPzfOsJkj406Sv
 s/kA==
X-Gm-Message-State: AB4q+uF5DfppQoO8tMlWpnR1UuHHlbd8FlVQh6odHinYPtUBXl9MBuKm
 YwHks2eh83DSL0QyuAFNJaET8BueVCeq5koqHDG4f+ykaPEHcr7DZo7O0nbY+mr1sWiMVZUbGRB
 fjF6soe8pVqpMSDfYI6a2RJuM3WHz12IaQHWBmWIP3TWFSJgCbxVBZMP+VAmMrMM+irAA
X-Gm-Gg: AZFdTZfxJJ35nQ5T4Ce4IhXSMyObCZI/TPGhd1FJgTzFiV7wCcmKFC8FnDnGrwSsT9Q
 Jb5jYZ1tvQiZ6yhnR/goGFqRloRcIoxcBxMhBxs1LTUCWw0qctciEj9EumDjgGLvJPN7cTW2+HG
 y55zLNsd9DdK2uLjDCsTizCK8egOZe1vbFQbXXa3rS5v4Na0OZRY0/d6CQHBVisHb4A0DapmEVG
 lqBy5LT9cpDq9BXKQiblkQukxO4nZHpeK7KnDkyGSNlmeazOjFSdBO6/POxkuZOkExt6x+GzgIo
 MLDu1qDYyTUifcdgg1wi0F+wJTpvuXADGBsj2lT94RbfYieSh9N8siiZc9916qVVnPn5btYooa0
 +3PF0mdPx7QrcJmkx1WH/KOlk4n6jSJfpwq/MD2NX7YGb4Oidyx6UiFL/Sb5RWof13Et099uC0E
 FAAKIHkIzUQ6LrVYnjrTzmYPfZtH0OdHhv42yHxgfr6F3So5RcGlmqM+IS4MJIMuglmya8qYB/9
 jTq3EfDMSaJT+cbLqPVOwy4Jzzv01R91ilpFdgHRrM1lZk/zl8U1JTvXbcQicpToIJuxS+s696I
 7SrxwVcr7U7apn4TvMrku0kuGpCUGKZGVEkXqaZlc6ry8Z1l9IJrqytGEQiaDDUbMydd9s+4bot
 NGhwpeaQOCs0nJB76t4Os8gtlZ4w4wuXA1S5JFd4fmGvkeQ3yJ4TPW6AJFP+Hd+e2gIioXCSevT
 bX3A3aV8dXLnsmtlygEaBEZPCwPzRfpJrAf7wmUg==
X-Received: by 2002:a05:600c:4e4b:b0:4bd:d4b0:93f2 with SMTP id
 5b1f17b1804b1-4bdd4b0941bmr212796985e9.16.1798288145408; 
 Sat, 26 Dec 2026 04:29:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13f133095sm17822070f8f.14.2026.12.26.04.29.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:29:05 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:29:04 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
X-Gerrit-Change-Number: 2493
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2493?usp=email>
X-Gerrit-Commit: 968a3eb1488272501fcac6689eded07ef3798a2d
References: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQzMDAwLklhYTRkODNkZTBhMThhODcxYzE4OGZkNzE3ZGRiODgyNWY4ZmRkMTE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c4bd799024a5a0420a45745d754f5bc08f2f68db-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQtc-000000006cu-0iGV
Subject: [Openvpn-devel] [S] Change in openvpn[master]: init: refuse "remote
 SKIP n" if n is not an integer
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4316259472349839084=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4316259472349839084==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="p2yYUMlDGCs="; charset=UTF-8

--p2yYUMlDGCs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2493?usp=3Demail

to review the following change=2E
=


Change subject: init: refuse "remote SKIP n" if n is not an integer
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

init: refuse "re=
mote SKIP n" if n is not an integer

The number of remotes to skip was read=
 with atoi()=2E "remote SKIP 2x"
on the management interface skipped two re=
motes, and "remote SKIP x"
skipped one=2E

Refuse the command if the parame=
ter is not an integer=2E OpenVPN then
still waits for an answer to the >REM=
OTE notification, like after any
other "remote" command that it does not un=
derstand=2E

Tested with a client that has four remotes: malformed numbers =
skipped
remotes before, and are refused with the change=2E "remote ACCEPT" =
still
works after the error=2E

Assisted-by: Claude Code:claude-opus-5-6
Ch=
ange-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
Signed-off-by: Camilo An=
dr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Co-Authored-By: =
Claude Opus 5=2E6 <noreply@anthropic=2Ecom>
Claude-Session: https://claude=
=2Eai/code/session_0194Lx4Qj2w4EgeFxwakRVsr
---
M src/openvpn/init=2Ec
1 fi=
le changed, 9 insertions(+), 3 deletions(-)



  git pull ssh://gerrit=2Eop=
envpn=2Enet:29418/openvpn refs/changes/93/2493/1

diff --git a/src/openvpn/=
init=2Ec b/src/openvpn/init=2Ec
index a393ccb=2E=2E70de2f5 100644
--- a/src=
/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -54,6 +54,7 @@
 #include "t=
un_afunix=2Eh"
 #include "schedule=2Eh"
 #include "options_string=2Eh"
+#in=
clude "options_util=2Eh"
 #include "resolve=2Eh"
 #include "acc=2Eh"
 
@@ -=
371,9 +372,14 @@
         }
         else if (!strcmp(p[1], "SKIP"))
      =
   {
-            flags =3D CE_MAN_QUERY_REMOTE_SKIP;
-            ret =3D =
true;
-            c->options=2Ece_advance_count =3D (p[2]) ? atoi(p[2]) : =
1;
+            int count =3D 1;
+            if (!p[2]
+                ||=
 atoi_constrained(p[2], &count, "remote SKIP", INT_MIN, INT_MAX, D_MANAGEME=
NT))
+            {
+                flags =3D CE_MAN_QUERY_REMOTE_SKIP;
+ =
               ret =3D true;
+                c->options=2Ece_advance_count=
 =3D count;
+            }
         }
         else if (!strcmp(p[1], "MOD"=
) && p[2] && p[3])
         {

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2493?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerr=
it-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
Gerrit-Change-Numbe=
r: 2493
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <c=
amilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--p2yYUMlDGCs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">init: refuse &quot;remote SKIP n&quot; if n =
is not an integer<br><br>The number of remotes to skip was read with atoi()=
=2E &quot;remote SKIP 2x&quot;<br>on the management interface skipped two r=
emotes, and &quot;remote SKIP x&quot;<br>skipped one=2E<br><br>Refuse the c=
ommand if the parameter is not an integer=2E OpenVPN then<br>still waits fo=
r an answer to the &gt;REMOTE notification, like after any<br>other &quot;r=
emote&quot; command that it does not understand=2E<br><br>Tested with a cli=
ent that has four remotes: malformed numbers skipped<br>remotes before, and=
 are refused with the change=2E &quot;remote ACCEPT&quot; still<br>works af=
ter the error=2E<br><br>Assisted-by: Claude Code:claude-opus-5-6<br>Change-=
Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119<br>Signed-off-by: Camilo Andr=
=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt;<br>Co-Author=
ed-By: Claude Opus 5=2E6 &lt;noreply@anthropic=2Ecom&gt;<br>Claude-Session:=
 https://claude=2Eai/code/session_0194Lx4Qj2w4EgeFxwakRVsr<br>---<br>M src/=
openvpn/init=2Ec<br>1 file changed, 9 insertions(+), 3 deletions(-)<br><br>=
</pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn ref=
s/changes/93/2493/1</pre><pre style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;"><span>diff --git a/src/openvpn/init=2Ec b/src/openvpn=
/init=2Ec</span><br><span>index a393ccb=2E=2E70de2f5 100644</span><br><span=
>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</spa=
n><br><span>@@ -54,6 +54,7 @@</span><br><span> #include &quot;tun_afunix=2E=
h&quot;</span><br><span> #include &quot;schedule=2Eh&quot;</span><br><span>=
 #include &quot;options_string=2Eh&quot;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#include &quot;options_util=2Eh&quot;</span><br><span>=
 #include &quot;resolve=2Eh&quot;</span><br><span> #include &quot;acc=2Eh&q=
uot;</span><br><span> </span><br><span>@@ -371,9 +372,14 @@</span><br><span=
>         }</span><br><span>         else if (!strcmp(p[1], &quot;SKIP&quot=
;))</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            flags =3D CE_MAN_QUERY_REMOTE_SKIP;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-            ret =3D true;</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-            c-&gt;options=2Ece_advan=
ce_count =3D (p[2]) ? atoi(p[2]) : 1;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            int count =3D 1;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            if (!p[2]</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                || atoi_constrained(p[2], &amp=
;count, &quot;remote SKIP&quot;, INT_MIN, INT_MAX, D_MANAGEMENT))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                flags =3D CE_MAN_QU=
ERY_REMOTE_SKIP;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
             ret =3D true;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                c-&gt;options=2Ece_advance_count =3D count;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><spa=
n>         }</span><br><span>         else if (!strcmp(p[1], &quot;MOD&quot=
;) &amp;&amp; p[2] &amp;&amp; p[3])</span><br><span>         {</span><br></=
pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2493?usp=3Demail">change 2493</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2493?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2493 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@ou=
tlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--p2yYUMlDGCs=--


--===============4316259472349839084==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4316259472349839084==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4316259472349839084==--

