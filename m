Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF372606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=V6y4AlGJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U90KgbZ/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aB+0etia;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KHawos1h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=hyBOUfo+CmZ1jwywZLjw1x11V0N1dsiK2OUIXDCwgQE=; b=V6y4AlGJxSuBpnMW9h6Q1W2+fE
	wWQUMChWRK11d3mherMm6yydFY3dt1M2euRJcYQLEH/rDXPmMaN4Hei0ZFP5KFBmzQH/HERmkRImJ
	mzGyugqDLAxtvFRELGSKYVGMSC6oEK8UwPaEWRIYe/7k5BWWWhrpCnLIBsYs5LL9sdCU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZUS-000000000ZU-2nIq;
	Tue, 15 Dec 2026 20:51:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZUR-000000000ZI-1ImM
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:51:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AGKkxUs5TBazYaqPfgjnsnKBdKa5p86wsp/5WDglDic=; b=U90KgbZ/uLFQeERT27P9u0qr7B
 NM16vsJGmEkmWtCH9UX6nAGlSSFDbBY7AFMEp22s4i002h224PuWXwxfguMLuODawN9cNTfLJHXww
 fmxsIH+3qPljNZF9fte9YTdS1zulDza5pH6qES+5dGxC1+ks9IjZKS9S48tlIjEWvOoA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AGKkxUs5TBazYaqPfgjnsnKBdKa5p86wsp/5WDglDic=; b=aB+0etiahNWGZB8zgo3Hq+7c5r
 3v0fkhUgAb5hddWVAsLOTR7HAInTVFCE9tZumKVDCLuhPLIO2WhyZc4CZW71Hdnpsmj7bO6cU5lIO
 0s8f4pqG1hszlQBiDAa7Z0g465WVdbMpmKKaa2xxEMFWgDiuTw58ZiLcxxYITXI/2P5I=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZUP-000000007AE-38HW for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:51:15 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso11032155e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797367867; x=1797972667; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=AGKkxUs5TBazYaqPfgjnsnKBdKa5p86wsp/5WDglDic=;
 b=KHawos1hwBhostlSBsy51ePG8jhc2416GVJcvE59tE3B0B1my4fkxTVKAetlpe5MkY
 /KTtS1agDBT6be298Reg1PPvuXTvOo9EEQlZfSA9lCwGuLtxJjQ8argkzMpJjrnGmNws
 BMVvuVOuHpnDxtp6WqBuv7ctR0sXei9RsB/PsGZbr9TrHwVgKoYdNrF2/wmLjqms/t2u
 81ZAyUGTO4VVeQAY+KVrz0ZtXy8SGGEpChPW+C+F58H1g9BpXz83ZI54haeGC3wUZ530
 ucNoajVsFaClb4CsV8jKTpn9qYgSyjHEo2plEPSjJhW5SBgt01kup9mSiM0ZVNEpCLiI
 2h4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797367867; x=1797972667;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AGKkxUs5TBazYaqPfgjnsnKBdKa5p86wsp/5WDglDic=;
 b=cDkRDyHnA+EyVrJlCmUbydmXiEUCHmbCbdSut8BMovOugxfW8aib8YMxhM610U6sol
 2JcYKdVcIvoFIV6aMeAseDxxqlxuUm+ao1a/8Nrd7l5lPw7RjnfMlfleHAEMYAxwsmH3
 6X+5HGAABudgqdb5gLRDdSnFkeR/cuCGpCHUfldYflM3YQ2MRAok4bAr0xIi9k/TolFf
 vwe5kotNbsbd+Ln9pSdY9igI6U0A5SfXbXLQppaHNRjeNrANKyE88gbfOGcCwcZXvEsT
 JEodkqwixnRDR7lJaHinKulkmhmBPLZnn4XvE/IY7b4VsM31+bJxorkMxTwLMmHLrQ7Q
 PK1g==
X-Gm-Message-State: AB4q+uGDfAzvwvZrj1cS7BK15Y95zrHOb8DduAZM/CFMtqFcvEjlzf7A
 3R4ggt9ROitlVCR0MfdvLDVQuaAvOCMXo3t/Lh43IY8sJXwj8br9jHE5arcqKtZXyk2oLwnNCZp
 A9EYhbMETLUJl7VF3GfEziRT6d1F2pCLBTlJlLcSVfj/4uKwLgRS3mzU6JAXbg80npLR+
X-Gm-Gg: AZFdTZcD9U94+Q6veveBTBCF1kQVxC50YLRiL7aX6Vw0ZT3vaiT/1HnZG9tXyJPU2oA
 96lQfpBGZ79Kddq3i3y+pioiPw4Hs5NZ92kfcDFn+DxVd1E9T6/eu7VgnSYhg01AqIGdgDw46VC
 240R9zb/UBnsRMDyVRie5/QJXFQDRbDQL3bsG2IeqAKAacSs8IIlpeYOwE+ljucIAhN3tVA7adx
 7m4P2lV080WADXZ9cy2m+qQnivMhWLrQ9nHPXcHTDjgwOzPKIJ5S3xWw9/Pxp96PG7rB1fOUShB
 sc3aoj2GUrk74JA0PP/BYyceWQyNN2Eqilb8DEFM0cY3TlbmWrKRPgNGkjlyEzKCaCCway6qi6O
 BfshFj1rSzbzIg5mNA0b9EJeAvuojx5eJmX3V3Hj02pTuTetbrojMncSrc8NekjN8U/FAnDHao+
 nJ0nTUtBSj4LRZIbrfLevJbrxqIj/aPkV/3p34WoHaLQLf0rFTAKPxZaVU+ZMk63Ln6BFNnl/4g
 iMoccFRmIiNW/M4FVKUDn1M/kn/YsAQeWHP5deBQpyf+7pPPuQetwhsH1xf7N74jTvpi7XgC95Z
 3sdGS486yy0no8MNf8Os9jdziA6YLrwi8WKYnR/GvfznUhHl8XNoSH6ohee4Sc3PNBo2zRVC9Id
 75bQIPOcAfYKwkKd0fm8NhVyWeypW
X-Received: by 2002:a05:600c:83c9:b0:4bd:8348:62b2 with SMTP id
 5b1f17b1804b1-4bd936c9588mr3029445e9.29.1797367865140; 
 Tue, 15 Dec 2026 12:51:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfe1070sm91233985e9.15.2026.12.15.12.51.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:51:04 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:51:04 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3
X-Gerrit-Change-Number: 2438
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2438?usp=email>
X-Gerrit-Commit: 4d6072eaeaab6d0679ced5a05d6d999fcdeff8e5
References: <gerrit.1797367863000.I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzY3ODYzMDAwLkkxNjZmN2E5N2YyMWI3ZTYyNjU5NTdjZTAzYmZjNzhiNmZhNGU1MWUzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <20631460a30881b28295863b1ea0a2c0a73162a1-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZUP-000000007AE-38HW
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: remove
 every pulled dhcp-option from the script env
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7060569575933623363=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7060569575933623363==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3+tBo4CAWRA="; charset=UTF-8

--3+tBo4CAWRA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2438?usp=3Demail

to review the following change=2E
=


Change subject: options: remove every pulled dhcp-option from the script =
env
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options=
: remove every pulled dhcp-option from the script env

delete_all_dhcp_fo()=
 moved "prev" to the current item even after it
had unlinked that item=2E W=
hen two foreign_option_* entries with a
dhcp-option sat next to each other =
in the env list, the second one was
"unlinked" from the already removed fir=
st one, so it stayed in the
list while foreign_option_index was still decre=
mented for it=2E

This runs when a PUSH_UPDATE replaces or removes --dhcp-o=
ption=2E The
--up script that runs after the update then still sees some of=
 the old
values, and new entries reuse the low numbers, so old and new valu=
es
get mixed=2E With

  push "dhcp-option WINS 10=2E174=2E0=2E53"
  push "d=
hcp-option WINS 10=2E174=2E0=2E54"
  push "dhcp-option NTP 10=2E174=2E0=2E5=
5"

a later PUSH_UPDATE of "dhcp-option WINS 10=2E174=2E0=2E99" made the cl=
ient
pass "foreign_option_1=3Ddhcp-option WINS 10=2E174=2E0=2E99" and
"fore=
ign_option_2=3Ddhcp-option WINS 10=2E174=2E0=2E54" to --up=2E After a
"-dhc=
p-option" update, foreign_option_2 with the old WINS server was
still passe=
d=2E

Walk the list with a pointer to the link instead, and only advance it=

past items that are kept=2E Also free the removed items when the env set
o=
wns them (gc =3D=3D NULL, as for c->c2=2Ees), like env_set_del() does; they=

used to be leaked on every update=2E

Tested with a server and client on 1=
27=2E0=2E0=2E1 and an --up script that
logs foreign_option_*: after the upd=
ate only the new values are left,
for update and for removal, and an ASan b=
uild reports no leaks=2E

GitHub: closes OpenVPN/openvpn#1174
Assisted-by: =
Claude Code:claude-opus-5-5
Change-Id: I166f7a97f21b7e6265957ce03bfc78b6fa4=
e51e3
Signed-off-by: Robson Pereira <robsonapwork@gmail=2Ecom>
---
M src/op=
envpn/options=2Ec
1 file changed, 25 insertions(+), 20 deletions(-)



  gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/38/2438/1

d=
iff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 05583c6=
=2E=2Efceaff4 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/option=
s=2Ec
@@ -1014,34 +1014,39 @@
 
 #if !defined(TARGET_ANDROID)
 static void
=
-delete_all_dhcp_fo(struct options *o, struct env_item **list)
+delete_all_=
dhcp_fo(struct options *o, struct env_set *es)
 {
-    struct env_item *cur=
rent, *prev;
+    ASSERT(es);
 
-    ASSERT(list);
+    struct env_item **l=
ink =3D &es->list;
 
-    for (current =3D *list, prev =3D NULL; current !=
=3D NULL; current =3D current->next)
+    while (*link)
     {
+        str=
uct env_item *current =3D *link;
+        const char *value =3D NULL;
+
   =
      if (!strncmp(current->string, "foreign_option_", sizeof("foreign_opti=
on_") - 1))
         {
-            const char *tmp_value =3D strchr(curren=
t->string, '=3D');
-            if (tmp_value && ++tmp_value)
+            =
value =3D strchr(current->string, '=3D');
+        }
+
+        if (value &=
& !strncmp(value + 1, "dhcp-option ", sizeof("dhcp-option ") - 1))
+       =
 {
+            /* Unlink the item and keep link pointing at the live
+    =
         * predecessor, so the next item is checked as well=2E */
+        =
    *link =3D current->next;
+            o->foreign_option_index--;
+     =
       if (!es->gc)
             {
-                if (!strncmp(tmp_value,=
 "dhcp-option ", sizeof("dhcp-option ") - 1))
-                {
-         =
           if (prev)
-                    {
-                        prev->=
next =3D current->next;
-                    }
-                    else
- =
                   {
-                        *list =3D current->next;
-   =
                 }
-                    o->foreign_option_index--;
-       =
         }
+                secure_memzero(current->string, strlen(current-=
>string));
+                free(current->string);
+                free(cu=
rrent);
             }
         }
-        prev =3D current;
+        else
=
+        {
+            link =3D &current->next;
+        }
     }
 }
 #end=
if /* if !defined(TARGET_ANDROID) */
@@ -3644,7 +3649,7 @@
     o->http_pro=
xy =3D NULL;
 #endif
 #else  /* if defined(_WIN32) || defined(TARGET_ANDROI=
D) */
-    delete_all_dhcp_fo(options, &es->list);
+    delete_all_dhcp_fo(=
options, es);
 #endif /* if defined(_WIN32) || defined(TARGET_ANDROID) */
 =
}
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2438?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I166f7a97f21b=
7e6265957ce03bfc78b6fa4e51e3
Gerrit-Change-Number: 2438
Gerrit-PatchSet: 1
=
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>

--3+tBo4CAWRA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2438?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">options: remove every pulled dhcp-option from the script e=
nv<br><br>delete_all_dhcp_fo() moved &quot;prev&quot; to the current item e=
ven after it<br>had unlinked that item=2E When two foreign_option_* entries=
 with a<br>dhcp-option sat next to each other in the env list, the second o=
ne was<br>&quot;unlinked&quot; from the already removed first one, so it st=
ayed in the<br>list while foreign_option_index was still decremented for it=
=2E<br><br>This runs when a PUSH_UPDATE replaces or removes --dhcp-option=
=2E The<br>--up script that runs after the update then still sees some of t=
he old<br>values, and new entries reuse the low numbers, so old and new val=
ues<br>get mixed=2E With<br><br>  push &quot;dhcp-option WINS 10=2E174=2E0=
=2E53&quot;<br>  push &quot;dhcp-option WINS 10=2E174=2E0=2E54&quot;<br>  p=
ush &quot;dhcp-option NTP 10=2E174=2E0=2E55&quot;<br><br>a later PUSH_UPDAT=
E of &quot;dhcp-option WINS 10=2E174=2E0=2E99&quot; made the client<br>pass=
 &quot;foreign_option_1=3Ddhcp-option WINS 10=2E174=2E0=2E99&quot; and<br>&=
quot;foreign_option_2=3Ddhcp-option WINS 10=2E174=2E0=2E54&quot; to --up=2E=
 After a<br>&quot;-dhcp-option&quot; update, foreign_option_2 with the old =
WINS server was<br>still passed=2E<br><br>Walk the list with a pointer to t=
he link instead, and only advance it<br>past items that are kept=2E Also fr=
ee the removed items when the env set<br>owns them (gc =3D=3D NULL, as for =
c-&gt;c2=2Ees), like env_set_del() does; they<br>used to be leaked on every=
 update=2E<br><br>Tested with a server and client on 127=2E0=2E0=2E1 and an=
 --up script that<br>logs foreign_option_*: after the update only the new v=
alues are left,<br>for update and for removal, and an ASan build reports no=
 leaks=2E<br><br>GitHub: closes OpenVPN/openvpn#1174<br>Assisted-by: Claude=
 Code:claude-opus-5-5<br>Change-Id: I166f7a97f21b7e6265957ce03bfc78b6fa4e51=
e3<br>Signed-off-by: Robson Pereira &lt;robsonapwork@gmail=2Ecom&gt;<br>---=
<br>M src/openvpn/options=2Ec<br>1 file changed, 25 insertions(+), 20 delet=
ions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/38/2438/1</pre><pre style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/options=
=2Ec b/src/openvpn/options=2Ec</span><br><span>index 05583c6=2E=2Efceaff4 1=
00644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/s=
rc/openvpn/options=2Ec</span><br><span>@@ -1014,34 +1014,39 @@</span><br><s=
pan> </span><br><span> #if !defined(TARGET_ANDROID)</span><br><span> static=
 void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-delete_all_dhcp_=
fo(struct options *o, struct env_item **list)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+delete_all_dhcp_fo(struct options *o, struct env_=
set *es)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    struct env_item *current, *prev;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    ASSERT(es);</span><br><span> </span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    ASSERT(list);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct env_item **link =3D &amp;es-&g=
t;list;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    for (current =3D *list, prev =3D NULL; current !=3D NULL; current =
=3D current-&gt;next)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    while (*link)</span><br><span>     {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        struct env_item *current =3D *link;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        const char *value =
=3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span>         if (!strncmp(current-&gt;string, &quot;foreign_option_&quot=
;, sizeof(&quot;foreign_option_&quot;) - 1))</span><br><span>         {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            const char *t=
mp_value =3D strchr(current-&gt;string, &#39;=3D&#39;);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            if (tmp_value &amp;&amp; ++tm=
p_value)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 value =3D strchr(current-&gt;string, &#39;=3D&#39;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        if (value &amp;&amp; !strncmp(value + 1, &quot;dhcp-option &qu=
ot;, sizeof(&quot;dhcp-option &quot;) - 1))</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            /* Unlink the item and keep link pointing at the =
live</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             * =
predecessor, so the next item is checked as well=2E */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            *link =3D current-&gt;next;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            o-&gt;fo=
reign_option_index--;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            if (!es-&gt;gc)</span><br><span>             {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-                if (!strncmp(tmp_val=
ue, &quot;dhcp-option &quot;, sizeof(&quot;dhcp-option &quot;) - 1))</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                    if (prev)</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                    {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                        =
prev-&gt;next =3D current-&gt;next;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                    }</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                    else</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                    {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                        *list =3D current-&gt;next;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                    }</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                    o-&gt;fo=
reign_option_index--;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              secure_memzero(current-&gt;string, strlen(current-&gt;string)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                f=
ree(current-&gt;string);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                free(current);</span><br><span>             }</span><b=
r><span>         }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     prev =3D current;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            li=
nk =3D &amp;current-&gt;next;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        }</span><br><span>     }</span><br><span> }</span><br><sp=
an> #endif /* if !defined(TARGET_ANDROID) */</span><br><span>@@ -3644,7 +36=
49,7 @@</span><br><span>     o-&gt;http_proxy =3D NULL;</span><br><span> #e=
ndif</span><br><span> #else  /* if defined(_WIN32) || defined(TARGET_ANDROI=
D) */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    delete_all_d=
hcp_fo(options, &amp;es-&gt;list);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    delete_all_dhcp_fo(options, es);</span><br><span> #endif=
 /* if defined(_WIN32) || defined(TARGET_ANDROID) */</span><br><span> }</sp=
an><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2438?usp=3Demail">change 2438</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2438?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn=
 </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Id: I166f7a97f21b7e6265957ce03bfc78b6fa4e=
51e3 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2438 </div>
=
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>

</body></html>
--3+tBo4CAWRA=--


--===============7060569575933623363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7060569575933623363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7060569575933623363==--

