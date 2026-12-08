Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039BA606A32F
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ld970l1P;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cRGXAsms;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jmUVGidj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BAZ5ZzFR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=maXkGuRcr7WPfQu13BaxZ1VJfYUD0wV6iStujY0/BPY=; b=Ld970l1P+Maw8/OOuJcJb8XZDd
	MUBLwP71NLdYZhnltd0/ifxiuqB5nVnE4th4AzQgp4by1UIE5oiaaQVuRL2Ql0JtIzbY+NFolYpJO
	QciiD9MA3Xsj2X085FcvVeDBW4A6iE5NFBdtA+FDU369bkYEr6X/wwT0sP5N2YZlCoqk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xasHR-000000001qP-32Lq;
	Tue, 08 Dec 2026 10:18:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xasHQ-000000001qI-3xRQ
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:18:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qdF1MHveGjgSWfc9aPnQWvK2Z7hoJJU1wC1bAB0rwc8=; b=cRGXAsms4ipMoUgauYgFmXTzNR
 NaI7g1mdtDpfYoA1YwebzXbM5NISkOMpPTkS9rA5hWgJMj4kXiktiV86UbG8VKsx4fRfMD8OuvuXF
 Mt3vPJpqkf28zKcgTLe4g6u0SYPIUKRaQ0SWXEvKCvh0OzGeh+8xNBvbnMxIWLEaqsrE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qdF1MHveGjgSWfc9aPnQWvK2Z7hoJJU1wC1bAB0rwc8=; b=jmUVGidjTcsvu/u1QICyHsM7Fe
 x5opOtxCnqAa2ppCVNOzyYBC89jw7SITE8r1hokvW1IySbuY84CAc4voQ4ky5BH8SHgmtDzMLYI9Q
 OG7p7OsVFkr3TMHjPJ8Ia3PGlqMTLiZ7AFpoGw524lPLy2qGCs/IrzIs4UkI7hNKzXAE=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xasHP-000000003oi-1RNJ for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:18:40 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a358881793so2530799f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 02:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796725113; x=1797329913; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qdF1MHveGjgSWfc9aPnQWvK2Z7hoJJU1wC1bAB0rwc8=;
 b=BAZ5ZzFRyfV+cS9tujqjn6vWEJUstnUZ2LUqg+olD43Y0WeZVL2vSPmyMT/7okeyDJ
 fQ/u+TKkD6xQdNFw+aedCvFaSdNO5n5wn8f/1BDznTCw0D+j48RRqD+6AlJZPlskPjYE
 F+jtvpq5EPLRYfQKNapru3hHf7BnynEv7eC/PmMNTBCNBz7ih6huFOrPda7DjFqex33K
 oTZSTPLiTXmFwE7Gl/WT8vSrxmwXFSDBZC/0UD/J96n3Zkr8ejrVP2RQGVzGJU947Ab7
 hFcjdEOaghnJpG20gDZ0o+QBq/Rp9/7K9zstheYYtUIASNp4iAIBemoHZHcJUnHnCRWo
 6k5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796725113; x=1797329913;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=qdF1MHveGjgSWfc9aPnQWvK2Z7hoJJU1wC1bAB0rwc8=;
 b=cvXNOqQ610VtyT9bx1UE8WgoZtEXGEQQ9Jx+GGRBptlQSUP4/svhpkQYyYiI8C8ZEQ
 4EU8+AcgXHvrhtoNwNw4X0ujeX32ZNEop1zSqYw5bhoBnIpNXe8tKE+yLOXvrk50bbJ5
 /KxNk4I0wBonhi9mCoaUkwe192ukDA1FXCQgZ0K6tIZGmhmWJ6jOWQoRvuNcQWpixoo4
 m/vTYQ1jUr4KU9MCCN6+C9ywai3FNjTSPX55T1fVihUZx/AYAd3IHcWIJQWSp6ufrs2P
 kuV97EQUDFeE3pZJoURTo+sh/hFzJFiIL4j4SOsZH/bIphKjzrX1TI7FahOEpAuRKVSO
 31kg==
X-Gm-Message-State: AB4q+uG32H2ShoM7/OUJYtnXsi1NujaykyF9QvSv7crfz0uqE83xcgkD
 nvi+g73N56/YAfNWXNP/17GhIwv/tEtpYaF0qZfZv7qsjBfg6ppub+c2Qd7sEvTgFWfLeakfLOQ
 TkAu35N5LFaTFlzxZLGhi7YWxAwjP7j7sloHBxjROPT8datrYJUl6WEDyiuEo9d33tVro
X-Gm-Gg: AZFdTZdkjWk5Xa48p2aiVy90gprFjR+7Ug1vypSCZhStyxOz59ubuq+/fSA1fhYw0sz
 UyR8tW4UBSAoolnKgFPwc24JyD0zvdSCDajGogN4d45HOwIcyHiYZi8aq2jpS3IGPhXnekI9nwN
 6Bit2rmJSFnRIL9nn+0a/aIchA0Wbrgr7B8sBlSx15fAc7dlNyYTPD6xLSyqjel7RUilKHWOEI9
 NQUl4MHdEwidqenu9TSzfLuqJgzIjo6Dygg74+I4NuEC+SewfBe8UXxDZwLxxZTi/M4BGpXAxJ7
 oqZpS/MRRWHohFG9PjZOrHUHx33zbU1PYvejzzEWAuHpX5cxEsEymqYoWi9OW07LxFXM9wNiWWM
 GxCb9Y3hiKljvYExI2BNaboDYg4UylDCRcXKMDjoL+GySMwT80s5K2NWmsU1QzvBN078rfXj1jy
 2KhLAnwwLDlcAg48SKqCg3ZnfAiXMeqnzYbWW+f78VBoj91RizXdkzyOVEDyum9gIkMmZNngeI7
 V4+CCe6rWFR7+w0++n7zmRC7dt/vSh0So7bysikw0Wvn9lKfmd43JQ3OMnVr6v5SWAlvitXEKlE
 yNgDeYq8a8aeI6V8GCH2aEV/YdL1wZK0OtFTnHPLrX6ABbtr31b5dXyoQNtu3EMTmuaY14prkSN
 HxOzNshMzfOcjulMipylil68YC3cvY9bGjvQx15lzQmXgD8c1hEYGszfPETjdV5ZzMddniSBbtn
 SNO8VTXcMb4lNgWw==
X-Received: by 2002:a05:6000:2904:b0:48e:d7c:4bc8 with SMTP id
 ffacd0b85a97d-4d1e291e0a9mr27911046f8f.7.1796725112540; 
 Tue, 08 Dec 2026 02:18:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174d08a6fsm31029602f8f.56.2026.12.08.02.18.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:18:32 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 10:18:31 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae
X-Gerrit-Change-Number: 2383
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2383?usp=email>
X-Gerrit-Commit: 85e0771fbf75667609596d26974ff5e6709ea8b1
In-Reply-To: <gerrit.1796074236000.I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae@gerrit.openvpn.net>
References: <gerrit.1796074236000.I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDc0MjM2MDAwLkkwZmIxMGM1YzkyMmE0MzdiMGE3ZjA2Yzk5ZTJmNjkyYThiM2Y4NmFlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a0cba56151a65b0fb529117750ac800554d2f227-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xasHP-000000003oi-1RNJ
Subject: [Openvpn-devel] [S] Change in openvpn[master]: domain_helper: add
 doxygen comments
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
Content-Type: multipart/mixed; boundary="===============4812922549989331453=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4812922549989331453==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ucrM9xFW63Q="; charset=UTF-8

--ucrM9xFW63Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Heiko Hund=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=
=3Demail )

The following approvals got outdated and were removed:
Code-Rev=
iew+2 by R=C4=83zvan Cojocaru


Change subject: domain_helper: add doxygen =
comments
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

doma=
in_helper: add doxygen comments

Document that the domain name character ch=
eck also accepts non-ASCII
bytes, which its name does not suggest=2E

Chang=
e-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae
Signed-off-by: Heiko Hund <=
heiko@ist=2Eeigentlich=2Enet>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383
Message-Id=
: <20261207212909=2E20927-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Eke=
rnel=2Eorg/openvpn-devel/20261207212909=2E20927-1-gert@greenie=2Emuc=2Ede
S=
igned-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/doma=
in_helper=2Eh
1 file changed, 17 insertions(+), 0 deletions(-)


  git pull=
 ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/83/2383/2

diff --=
git a/src/openvpn/domain_helper=2Eh b/src/openvpn/domain_helper=2Eh
index b=
e9c116=2E=2Eea21a22 100644
--- a/src/openvpn/domain_helper=2Eh
+++ b/src/op=
envpn/domain_helper=2Eh
@@ -21,6 +21,16 @@
  *  51 Franklin Street, Fifth F=
loor, Boston, MA 02110-1301 USA=2E
  */
 
+/**
+ * Check if a character is =
allowed in a domain name
+ *
+ * Besides letters and digits, dots, dashes a=
nd underscores are allowed=2E
+ * Non-ASCII bytes are accepted as well, so =
that UTF-8 encoded names pass=2E
+ *
+ * @param  c        character to chec=
k
+ *
+ * @return bool to indicate if the character is allowed
+ */
 static=
 inline bool
 is_allowed_domain_ascii(unsigned char c)
 {
@@ -30,6 +40,13 @=
@
            || c =3D=3D '=2E' || c =3D=3D '-' || c =3D=3D '_' || c >=3D 0=
x80;
 }
 
+/**
+ * Check if a domain name contains only allowed characters
=
+ *
+ * @param  domain   NUL terminated domain name
+ *
+ * @return bool to=
 indicate if the domain name is valid
+ */
 static inline bool
 validate_do=
main(const char *domain)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2383?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae
Gerrit-Change-Number=
: 2383
Gerrit-PatchSet: 2
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=
=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>

--ucrM9xFW63Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Heik=
o Hund=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">domai=
n_helper: add doxygen comments<br><br>Document that the domain name charact=
er check also accepts non-ASCII<br>bytes, which its name does not suggest=
=2E<br><br>Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae<br>Signed-o=
ff-by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt;<br>Acked-by: Razvan =
Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2383<br>Message-Id: &lt;20261207212909=2E20927-1-gert=
@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2=
0261207212909=2E20927-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/domain_helper=
=2Eh<br>1 file changed, 17 insertions(+), 0 deletions(-)<br><br></pre><pre =
class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/8=
3/2383/2</pre><pre style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;"><span>diff --git a/src/openvpn/domain_helper=2Eh b/src/openvpn/d=
omain_helper=2Eh</span><br><span>index be9c116=2E=2Eea21a22 100644</span><b=
r><span>--- a/src/openvpn/domain_helper=2Eh</span><br><span>+++ b/src/openv=
pn/domain_helper=2Eh</span><br><span>@@ -21,6 +21,16 @@</span><br><span>  *=
  51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA=2E</span><br><=
span>  */</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Check=
 if a character is allowed in a domain name</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * Besides letters and digits, dots, dashes and underscores are allo=
wed=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Non-ASCII =
bytes are accepted as well, so that UTF-8 encoded names pass=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * @param  c        character to check</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * @return bool to indicate if the character i=
s allowed</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span>=
<br><span> static inline bool</span><br><span> is_allowed_domain_ascii(unsi=
gned char c)</span><br><span> {</span><br><span>@@ -30,6 +40,13 @@</span><b=
r><span>            || c =3D=3D &#39;=2E&#39; || c =3D=3D &#39;-&#39; || c =
=3D=3D &#39;_&#39; || c &gt;=3D 0x80;</span><br><span> }</span><br><span> <=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * Check if a domain name contains o=
nly allowed characters</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  dom=
ain   NUL terminated domain name</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @=
return bool to indicate if the domain name is valid</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span> static inline bool</=
span><br><span> validate_domain(const char *domain)</span><br><span> {</spa=
n><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2383?usp=3Demail">change 2383</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2383?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b=
3f86ae </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2383 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>

</body></html>
--ucrM9xFW63Q=--


--===============4812922549989331453==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4812922549989331453==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4812922549989331453==--

