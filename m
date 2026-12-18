Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C09606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PRMDNsoY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GshRWgzs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BAuNWzf5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SBCXDSlW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HdZ79f4pTGtFwoVbvTJu4zOJeH0dcmfWulnfySVL+uE=; b=PRMDNsoYfn4XlS87tt7eUVgmvy
	gH9SEVAaJbVdPGmYhjiwaBVKBHMmBIHV/oiUdY+dg3hZTdbDEFp2VwNSfAL5icpTwbBHi77E2R9MA
	XXvYGFLK2aP4LiQUFZlTpARqo9sDdPPj/DMVXUGpCSoF+wg+qkYtCp36YMpVlGAYb980=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeVQC-000000001Qb-0mCi;
	Fri, 18 Dec 2026 10:42:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeVQ9-000000001QV-3kAm
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:42:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5mh+BhPuoxPB0U6Wh1MwWRK1PZm51YcTb4/r2MrS72g=; b=GshRWgzszlPpDM3BfrEJpzJVvi
 8oAolmPunJarb89q3h8JdlihCchE0u63qjietLqGmgpd8C6iYexc58cD6gnYZawmZ3OnRPRdTbwGU
 brU1ZamwrkAF6J3xtv1beFuIMb6/8S7xcstwMjUWmJuQjV6DgXZ/roj9/u/9SOGPBtCg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5mh+BhPuoxPB0U6Wh1MwWRK1PZm51YcTb4/r2MrS72g=; b=BAuNWzf5Dxz4G6jan6ayLKWKSx
 SuT22Ljh40BEYmLq0BiXJnPv1ZD6qZFtko583FBYroU9T1pe0K2UfzvRnQ0/D4b2893E6cJTbsUkC
 gYOkWFhmo49AQDG38AQNRqnCJnXK1tJtPT22f6b3zIfxGYILVZLPpQTi/ntNtpN1bTdI=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeVQ8-000000003OU-0QwS for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:42:41 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so366236f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 02:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797590553; x=1798195353; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5mh+BhPuoxPB0U6Wh1MwWRK1PZm51YcTb4/r2MrS72g=;
 b=SBCXDSlWn7877SSgiSDQD/Tc+PPYcJVaYUYX8b9heAYzgrjrx2UpqUWBPHnZtzPc2C
 68slb0Dui36Jmu1Ggs7a6q5h99DOA9RmjxOTdKqReqP8P+BIx1XxEco7JBxYtQ/nZGkM
 e0mLdFDDvnG75IVR8/YMCyJabDHMswJfwZLV2MePdAxmJ9u3Zba6OR/+844J0D387H0Q
 A//4odtdPrIezscBQbs3BZeM8dgVFyW71p1vS3CDaW+6IJy4LRoYxbtfwndWJzCSq8pK
 HoN9nF4ad90GF0WvHd5OyeT66jpBeH+sOXajPTPVccoTM4UMyYLwqsczOGGm5dLxFfFJ
 eXDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797590553; x=1798195353;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5mh+BhPuoxPB0U6Wh1MwWRK1PZm51YcTb4/r2MrS72g=;
 b=AFgkDO/JH198lBPZguN+3H753qHtjobk799S3d6M2pCHS6NXBTR4sUe/iHS3NDW16J
 uUt7udGD7KweckbAteGGJXho/qy81khuNQ5Jv8ha9t5nrW11jgOWDxAo00JKCysFawEz
 vLMc9o7lwRZt3qo4Aedn+8zYOc6DCAAS4MeyPpbpzq501pOjxRlPdvYtdhLOWoJCONUx
 gYVYbmQOiltYd9u68V6T//L5cAEA8IKNB6cRuPVN98Zch+MOnFKYJO5S8g3PALa7Qe1h
 tvuTHV7um0t3DwRcFNZeEr3RrUCcmeAhr/f2uCULfJyuF8u0vpSeQeE2Jm9oLNns2NUI
 EpiA==
X-Gm-Message-State: AB4q+uFDOglxydYCe6+VBFOprneHuOckuggafl0YYRAMQV8MwbclsiwN
 zjZDfdOe/IxY0Qt8nuG8HPTFApYtGOGZ3+mx4t4MTd8WoWuK6FAU4TlXGQ9GIMI/dA0vUSU30k1
 Z76IGimZHubg2MUSZU9hWdQHRWkvc1/Zwt0JpEG9eUOwJZoxyQCcxHzr7jezqAXNQ29IdRWRyNI
 zKHGhJ9Q==
X-Gm-Gg: AZFdTZcecN2w1/rw2F1eskm2/hDD2smwWkyjla8oFK1VVKrai7l99HmQdaR0IUKOeU1
 FJlmc8PhuqoqK55RC3UW3X5wqPZWQg9aPIx23KbRQG+XE2FAdD7lwnPIn9SbBvElHWRBAXp9+wj
 LRRks/baE3YDNGKE/iYPDN2LTIj0MuHRnrCY5oqAG9jUvmhX5Cbvmg+wYrAfocrjWSw7Tsg3Qqt
 IEar5s097fmtyt3Dg+HnjyjNrLbxsbfN/bF4rJjM5T1PuWEsADJ5kBDVX6RDnO7UskWEEF+XInq
 C+vwKskKV2kvFSaHsSa5kVExjdTzSsrZ26gw6g9wTEJWSNjydFL816Sqvfafiga12xNOfm+RoNN
 5fli5DUwwRnl1sBn3r9U4NBdQ4PD1UhtgqQsPZuqxyb36PQConhhsXmcidvA+oyPa8bpb0lAVaU
 eB6dydbBdh9odPPLwDl58PNTqgcRPqqEbpTIMeMZtgFNJ7d8zP2oZaTye8qwPgTnbt8mhwmMo1T
 2MjWGA36ZVF+dVdZLIguSSNorztpQVJ5f1ogjGvaMvJftt85ivdvVDQ46hem0US3MyozkXUEe5r
 Ej21Azk7YcaWRwPwVjwUW40NcHZGN+/AaW2jRK3HFO5NPk+k48EDvYGOrSlf51y0QvE20/0udW9
 hSlSPAMMtT7oBWAtRo+9cJyAHy2LE7XHxT9o6UDEs0gfEhuvksJ3jMie4frn0w/uoJxXq9ZJIQp
 vIZvvamrFKJSofY830I/2iEArVEt6u/Ue48z2oqAMyBb2QEsEGjvb2gaCjYFg=
X-Received: by 2002:a05:6000:2601:b0:4eb:fadf:c426 with SMTP id
 ffacd0b85a97d-4ec1e422fccmr8735782f8f.36.1797590553205; 
 Fri, 18 Dec 2026 02:42:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb6d1e21fbsm14544931f8f.47.2026.12.18.02.42.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:42:32 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 10:42:31 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id18f39e6310a85b372c638d982f6dfb79d697760
X-Gerrit-Change-Number: 2439
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2439?usp=email>
X-Gerrit-Commit: 992462beaa7acd739da6bc0d63b5c1426e56c0e1
In-Reply-To: <gerrit.1797367928000.Id18f39e6310a85b372c638d982f6dfb79d697760@gerrit.openvpn.net>
References: <gerrit.1797367928000.Id18f39e6310a85b372c638d982f6dfb79d697760@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzY3OTI4MDAwLklkMThmMzllNjMxMGE4NWIzNzJjNjM4ZDk4MmY2ZGZiNzlkNjk3NzYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c28537e9362bc8d96d5668a83650c995a10b04e8-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeVQ8-000000003OU-0QwS
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: options: let a
 later --crl-verify reset directory mode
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
Content-Type: multipart/mixed; boundary="===============0006681339991317718=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0006681339991317718==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vWr+MVGFZUQ="; charset=UTF-8

--vWr+MVGFZUQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
439?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: options: let a later=
 --crl-verify reset directory mode
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

options: let a later --crl-verify reset directory mo=
de

"crl-verify <dir> dir" sets SSLF_CRL_VERIFY_DIR, but a later
"crl-verif=
y <file>" only replaced the path and kept the flag=2E OpenVPN
then treated =
the CRL file as a CRL directory: the file was never
loaded, and the per-cer=
tificate lookup of "<file>/<serial>" always
fails, which verify_check_crl_d=
ir() takes as "not revoked"=2E

In most setups the startup access check cat=
ches this, because it
wants the "directory" to be executable, so OpenVPN re=
fuses to start
with a confusing error=2E If the CRL file happens to have an=
 execute
bit, OpenVPN starts and accepts revoked certificates=2E

Clear the=
 flag for every --crl-verify, so the last one wins, mode
included=2E

Teste=
d with a p2p TLS server and client (--dev null) and a revoked
client certif=
icate: with "crl-verify <dir> dir" followed by
"crl-verify crl=2Epem", Open=
VPN used to refuse to start, or, with
crl=2Epem made executable, accepted t=
he revoked client=2E Now it starts,
loads crl=2Epem and rejects the revoked=
 client while still accepting a
valid one=2E A single --crl-verify, and fil=
e followed by dir, behave as
before=2E

GitHub: closes OpenVPN/openvpn#1177=

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: Id18f39e6310a85b372c63=
8d982f6dfb79d697760
Signed-off-by: Robson Pereira <robsonapwork@gmail=2Ecom=
>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2439
Message-Id: <20261215221028=2E20848-1-=
gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-deve=
l@lists=2Esourceforge=2Enet/msg42735=2Ehtml
Signed-off-by: Gert Doering <ge=
rt@greenie=2Emuc=2Ede>
---
M src/openvpn/options=2Ec
1 file changed, 2 inse=
rtions(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/39/2439/2

diff --git a/src/openvpn/options=2Ec b/src/o=
penvpn/options=2Ec
index c8441f1=2E=2E8d0169d 100644
--- a/src/openvpn/opti=
ons=2Ec
+++ b/src/openvpn/options=2Ec
@@ -7307,6 +7307,8 @@
     else if (s=
treq(p[0], "crl-verify") && p[1] && ((p[2] && streq(p[2], "dir")) || !p[2])=
)
     {
         VERIFY_PERMISSION(OPT_P_GENERAL | OPT_P_INLINE);
+       =
 /* the last --crl-verify wins, including its mode */
+        options->ssl=
_flags &=3D ~SSLF_CRL_VERIFY_DIR;
         if (p[2] && streq(p[2], "dir"))
=
         {
             options->ssl_flags |=3D SSLF_CRL_VERIFY_DIR;

-- 
T=
o view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2439?usp=3Demail
T=
o unsubscribe, or for help writing mail filters, visit https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Pro=
ject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id18f39e6310a85b372c6=
38d982f6dfb79d697760
Gerrit-Change-Number: 2439
Gerrit-PatchSet: 2
Gerrit-O=
wner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <ra=
zvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esource=
forge=2Enet>

--vWr+MVGFZUQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2439?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">options: let a later --crl-verify reset directory mode<br><br>&quot;crl=
-verify &lt;dir&gt; dir&quot; sets SSLF_CRL_VERIFY_DIR, but a later<br>&quo=
t;crl-verify &lt;file&gt;&quot; only replaced the path and kept the flag=2E=
 OpenVPN<br>then treated the CRL file as a CRL directory: the file was neve=
r<br>loaded, and the per-certificate lookup of &quot;&lt;file&gt;/&lt;seria=
l&gt;&quot; always<br>fails, which verify_check_crl_dir() takes as &quot;no=
t revoked&quot;=2E<br><br>In most setups the startup access check catches t=
his, because it<br>wants the &quot;directory&quot; to be executable, so Ope=
nVPN refuses to start<br>with a confusing error=2E If the CRL file happens =
to have an execute<br>bit, OpenVPN starts and accepts revoked certificates=
=2E<br><br>Clear the flag for every --crl-verify, so the last one wins, mod=
e<br>included=2E<br><br>Tested with a p2p TLS server and client (--dev null=
) and a revoked<br>client certificate: with &quot;crl-verify &lt;dir&gt; di=
r&quot; followed by<br>&quot;crl-verify crl=2Epem&quot;, OpenVPN used to re=
fuse to start, or, with<br>crl=2Epem made executable, accepted the revoked =
client=2E Now it starts,<br>loads crl=2Epem and rejects the revoked client =
while still accepting a<br>valid one=2E A single --crl-verify, and file fol=
lowed by dir, behave as<br>before=2E<br><br>GitHub: closes OpenVPN/openvpn#=
1177<br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: Id18f39e6310=
a85b372c638d982f6dfb79d697760<br>Signed-off-by: Robson Pereira &lt;robsonap=
work@gmail=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg=
&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2439<br>Mess=
age-Id: &lt;20261215221028=2E20848-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: ht=
tps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg4=
2735=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<=
br>---<br>M src/openvpn/options=2Ec<br>1 file changed, 2 insertions(+), 0 d=
eletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/39/2439/2</pre><pre style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/opt=
ions=2Ec b/src/openvpn/options=2Ec</span><br><span>index c8441f1=2E=2E8d016=
9d 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++=
 b/src/openvpn/options=2Ec</span><br><span>@@ -7307,6 +7307,8 @@</span><br>=
<span>     else if (streq(p[0], &quot;crl-verify&quot;) &amp;&amp; p[1] &am=
p;&amp; ((p[2] &amp;&amp; streq(p[2], &quot;dir&quot;)) || !p[2]))</span><b=
r><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_GENERAL | O=
PT_P_INLINE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  /* the last --crl-verify wins, including its mode */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        options-&gt;ssl_flags &amp;=3D ~=
SSLF_CRL_VERIFY_DIR;</span><br><span>         if (p[2] &amp;&amp; streq(p[2=
], &quot;dir&quot;))</span><br><span>         {</span><br><span>           =
  options-&gt;ssl_flags |=3D SSLF_CRL_VERIFY_DIR;</span><br></pre><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2439?usp=3De=
mail">change 2439</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2439?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Id18f39e6310a85b372c638d982f6dfb79d697760 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2439 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=


</body></html>
--vWr+MVGFZUQ=--


--===============0006681339991317718==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0006681339991317718==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0006681339991317718==--

