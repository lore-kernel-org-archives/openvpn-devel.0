Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3407606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bOj1hsFW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=m5bq9lWZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lWNExRS/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=StBozQO8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KdekcXW13Lz2J4vpA6AddsTo6mAq9430LF+X3a4yGSo=; b=bOj1hsFWuUfbcRRTwk2nDnFrPf
	RBwKCjLb5m/OoO0tuZTtfI1Thu1RQoQFQHbHtgr0JZss5+yS5U0PhztZYJ5IASKGiwKBnKZOmOzWy
	vWzaslksz4A/zn0qLR6afNsmqiRfBA47gS2nEoYkk2B52O/8dJsiJnNyJFyA1DjsI9/I=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY3Qz-000000006I8-2rmT;
	Mon, 30 Nov 2026 15:36:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY3Qy-000000006I2-2kEC
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:36:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1wNdyGyuEN6ZqkWs5tELsMDzlbKF+42XfDVIE1LLpGc=; b=m5bq9lWZXtPOoiaA3DmqPy7CEQ
 us80xRUAzH7l0NF0IgcB92xpxNuL1XKwTfcfdE5P/76rSu9tGyxXjyzTEuKaCZqpos8Hts8/AiYoi
 2dQyI7spDi58O7dRYYPeME0yP4tfaqNTOaR7lJ7QqJIsv6Kdu1DNC4vUW1Yobtz5SIPw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1wNdyGyuEN6ZqkWs5tELsMDzlbKF+42XfDVIE1LLpGc=; b=lWNExRS/LWwSdcuPP3Py/CAP8q
 IOy5Ljx32hI9esM+Yx1YjiwVqr7Jq5jWmmMJM/IH22dGbwvoOOAeJZXIbBMCAIx5VSVvbRl5XPdW3
 mz7alFeqBYkdn6B4T4ialAVuehkOt9wV+Xiwx99HzXHNIJkQhbJblcJJhmtYAIsSAHkQ=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY3Qw-000000007lb-3XZD for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:36:52 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-491846221ffso9378506f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 07:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796053004; x=1796657804; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1wNdyGyuEN6ZqkWs5tELsMDzlbKF+42XfDVIE1LLpGc=;
 b=StBozQO8ec9FxXpEtdE686Z3ns9xrtOgvggzWGU7yuFwi7qLUxO9xvuS7ETVpakE84
 m9LyLRmL94HnwiPf3LBGsb6XcGZX+YWkh2CxsR5KdsgJnZ8HCLWsAG1d38lGiyPL+YHZ
 t3Gueb67aF2ooDq7su4M4mYmtUJtzJnD7ymN3k/sUHRgc/AjJKDqNfAXxFW0IlLNar3e
 qCo3jyPP54MipOAm6bU4zGrzVRMhechnSLTLYqP6ks2OWwtlIU3Lu7grzqf1O+ffVs0e
 b45ALbBYSn2FzLPGbeJdPP1Xq++CJ0Pz6OpSINQ4pFph5Jx4V6e7PKrxNx0Zs2KmAVIA
 6Zew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796053004; x=1796657804;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1wNdyGyuEN6ZqkWs5tELsMDzlbKF+42XfDVIE1LLpGc=;
 b=Qe/5NjVV8iNb6fshDpwvV96YxL7Bzi72ttTxCoKLvloVJ9hvI3L+/lGtIx2IjsN759
 Fh1Z0rL0CWu02OnclB383wVZGKvwIKCgh0qrsgufTyusFqewBvtwTesw7KXYl4Ba7rar
 10qXBSB9GNYZrx8wJaFBYUAJj5Sv6mr8Yn+bZUWJeNX//A8aQnNeZUy6y/bfcTxHPg7W
 nBPXfX1PBK/9mQQqvVmDuWTG8CgUPxoTiz7tVcFwF2xrLK8PHVX4ArqzrPvKAvRYPrvM
 aiNepkclNPynL/sWIsAuAvMfzv2Ua2/35A0JoKNoxvyfLsYLMxmsJUc0fxAQjWgMhcf3
 FU9Q==
X-Gm-Message-State: APuU4Z/9R2oFcEGy3QhzUkEXAe2sz1C0/oywlqTggFYf1qAMxeLWg5x0
 oXGOOYPsaA7DOEY44aDq+7vmJwxPJLqchzqy+LToE5wclA1eOyoVCAX+zxHcDXv2mg3L2tYbGUZ
 KSvuySWYnx0bm1fsIcZMW7wmWgN+YFXE/CDcBQ4Xaz8g2Mwqk4vjUNVEQ/ZjfE6NQUchK
X-Gm-Gg: AZFdTZdrhFRHhGq6Gp2k9c6/drByan8E6idPnSK9H924GEOGd6agKfvA0gGGWmLI1Id
 JyQXYyz9CTSUnyUpbRhIIR71Vo/mrNdAwE1jbwNsb6J+D6U+SIGziBSrqA9CuH1LQEb/i6eCQDH
 CWFMSchhrSeFC/04Q7+MUVv4Q3cNyBeDHaxnmN97CldESrvg2XjGX3dbTt9eY3nZvA5kouaJv+0
 Em4OL/p5b8ZBRQmqT6981YWKE0Ssy4tUmN1w9KKANQVcqOXPGbJiX3LKkqvHmva/90oys1JrgMV
 MBk3lDA7Y0ClrUDHV5uVpfFpbQpQNWjlzUq2YxQ8zNagp84YDbWQ0uaKB+0K3QDCNKBKv9NRfjR
 XmuJGNT8+2QXaSeD3GbZ4H/XMF++R1zix4onxezEzT0yRuO+eE7T1fFNMB8mmEeKKLuR55E3O24
 JOUR+k65UxnNGu6AuTIKr6W7mYRznTSLOsKUBn3B+oTWRdk01jskJoNtVKHp8iIH8VsE1qq8H/H
 iSAp/AyNzK7AaC77os3yMhCfkTUCfOcxhPvG/jsK33fOBhCoJAhkmrvvN6w4xpUaTij5XZKz6Ye
 ljo+83fj5hzsBoV0eGlQ4cnA8XHdnhpwTSKaDC57ML0vqkA8MdsOtxNT3TsD2Llhkf+5zjyCq/G
 Y62hKzkS8W7Jr32f2s7hOvJjy1fIvrVjwQhxQGJMvUPmT3tBN6o9O4U8dcHOz8MS+aVYNRLJqvy
 77/BZfxyD/NRpcWMg=
X-Received: by 2002:a05:6000:4b1e:b0:49f:800e:aefc with SMTP id
 ffacd0b85a97d-4abb1baaa33mr64842563f8f.14.1796053003892; 
 Mon, 30 Nov 2026 07:36:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm40882210f8f.54.2026.11.30.07.36.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:36:43 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 15:36:42 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
X-Gerrit-Change-Number: 2372
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2372?usp=email>
X-Gerrit-Commit: 337675cb94154edb39050c63f95214ba4195f74f
In-Reply-To: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
References: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc5Nzg3MDAwLkllNjIyMjFlYjgyNTZhNjY5MWU0ZmNjYWVmMmUxZWIwZThmNDljODM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7e60a798acd2374b6f442cd40ed9d32f577a1a78-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY3Qw-000000007lb-3XZD
Subject: [Openvpn-devel] [S] Change in openvpn[master]: t_client: don't
 abort the script on a stuck tentative state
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
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7746650931881802998=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7746650931881802998==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="WYYywzfJRFQ="; charset=UTF-8

--WYYywzfJRFQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2372?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: t_client: don't abort the=
 script on a stuck tentative state
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

t_client: don't abort the script on a stuck tentativ=
e state

Fail only the affected test run instead of exiting the script=2E B=
efore
openvpn starts, skip the run and clean up=2E While it runs, record th=
e
failure and carry on=2E Drop the post-openvpn check: anything left over
f=
rom openvpn already fails the pre/post comparison=2E

Github: closes OpenVP=
N/openvpn#1161
Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
Signed-=
off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2372
Message-Id: <20261130104318=2E21428-1-gert@greenie=2Emuc=2Ede>
URL: =
https://lore=2Ekernel=2Eorg/openvpn-devel/20261130104318=2E21428-1-gert@gre=
enie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M=
 tests/t_client=2Esh=2Ein
1 file changed, 10 insertions(+), 10 deletions(-)=



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/72/23=
72/3

diff --git a/tests/t_client=2Esh=2Ein b/tests/t_client=2Esh=2Ein
inde=
x d81cef0=2E=2E4037d5a 100755
--- a/tests/t_client=2Esh=2Ein
+++ b/tests/t_=
client=2Esh=2Ein
@@ -265,7 +265,7 @@
 
 # ---------------------------------=
-------------------------
 # check ifconfig output on whether some address =
is in "tentative" state
-# repeats calling get_ifconfig_route until it does=
 not
+# repeats calling get_ifconfig_route until it does not, fails after 3=
0s
 #  arg1: log file
 check_tentative_state()
 {
@@ -414,8 +414,15 @@
    =
 output "save pre-openvpn ifconfig + route"
     get_ifconfig_route >$LOGDI=
R/$SUF:ifconfig_route_pre=2Etxt
     if ! check_tentative_state $LOGDIR/$SU=
F:ifconfig_route_pre=2Etxt; then
+        output "skip rest of sub-tests fo=
r test run $SUF=2E"
+        SUMMARY_FAIL=3D"$SUMMARY_FAIL $SUF"
+        e=
xit_code=3D30
         printf "$outbuf"
-        exit 1
+        if [ -n "$=
test_cleanup" ]; then
+            echo "cleaning up: '$test_cleanup'"
+   =
         eval $test_cleanup
+        fi
+        continue
     fi
 
     ou=
tput "\nrun pre-openvpn ping tests - targets must not be reachable=2E=2E=2E=
"
@@ -523,10 +530,7 @@
     # compare whether anything changed in ifconfig/=
route setup?
     output "save ifconfig+route"
     get_ifconfig_route >$LO=
GDIR/$SUF:ifconfig_route=2Etxt
-    if ! check_tentative_state $LOGDIR/$SUF=
:ifconfig_route=2Etxt; then
-        printf "$outbuf"
-        exit 1
-    =
fi
+    check_tentative_state $LOGDIR/$SUF:ifconfig_route=2Etxt
 
     if [=
 "$expect_ifconfig4" =3D "-" ]; then
         output "skip ifconfig+route c=
heck"
@@ -564,10 +568,6 @@
 
     output "\nsave post-openvpn ifconfig + ro=
ute=2E=2E=2E"
     get_ifconfig_route >$LOGDIR/$SUF:ifconfig_route_post=2Et=
xt
-    if ! check_tentative_state $LOGDIR/$SUF:ifconfig_route_post=2Etxt; =
then
-        printf "$outbuf"
-        exit 1
-    fi
 
     output -n "co=
mpare pre- and post-openvpn ifconfig + route=2E=2E=2E"
     if diff $LOGDIR=
/$SUF:ifconfig_route_pre=2Etxt \

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2372?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
Gerrit-Change-N=
umber: 2372
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-d=
evel <openvpn-devel@lists=2Esourceforge=2Enet>

--WYYywzfJRFQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2372?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">t_c=
lient: don&#39;t abort the script on a stuck tentative state<br><br>Fail on=
ly the affected test run instead of exiting the script=2E Before<br>openvpn=
 starts, skip the run and clean up=2E While it runs, record the<br>failure =
and carry on=2E Drop the post-openvpn check: anything left over<br>from ope=
nvpn already fails the pre/post comparison=2E<br><br>Github: closes OpenVPN=
/openvpn#1161<br>Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835<br>Si=
gned-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Ger=
t Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2372<br>Message-Id: &lt;20261130104318=2E21428-1-g=
ert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-deve=
l/20261130104318=2E21428-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert D=
oering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M tests/t_client=2Esh=2Ein=
<br>1 file changed, 10 insertions(+), 10 deletions(-)<br><br></pre><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/72/2=
372/3</pre><pre style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;"><span>diff --git a/tests/t_client=2Esh=2Ein b/tests/t_client=2Esh=
=2Ein</span><br><span>index d81cef0=2E=2E4037d5a 100755</span><br><span>---=
 a/tests/t_client=2Esh=2Ein</span><br><span>+++ b/tests/t_client=2Esh=2Ein<=
/span><br><span>@@ -265,7 +265,7 @@</span><br><span> </span><br><span> # --=
--------------------------------------------------------</span><br><span> #=
 check ifconfig output on whether some address is in &quot;tentative&quot; =
state</span><br><span style=3D"color: hsl(0, 100%, 40%);">-# repeats callin=
g get_ifconfig_route until it does not</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+# repeats calling get_ifconfig_route until it does not, =
fails after 30s</span><br><span> #  arg1: log file</span><br><span> check_t=
entative_state()</span><br><span> {</span><br><span>@@ -414,8 +414,15 @@</s=
pan><br><span>     output &quot;save pre-openvpn ifconfig + route&quot;</sp=
an><br><span>     get_ifconfig_route &gt;$LOGDIR/$SUF:ifconfig_route_pre=2E=
txt</span><br><span>     if ! check_tentative_state $LOGDIR/$SUF:ifconfig_r=
oute_pre=2Etxt; then</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        output &quot;skip rest of sub-tests for test run $SUF=2E&quot;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        SUMMARY_FAIL=3D=
&quot;$SUMMARY_FAIL $SUF&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        exit_code=3D30</span><br><span>         printf &quot;$ou=
tbuf&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        exi=
t 1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if [ -n =
&quot;$test_cleanup&quot; ]; then</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            echo &quot;cleaning up: &#39;$test_cleanup&#39;&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            eva=
l $test_cleanup</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        conti=
nue</span><br><span>     fi</span><br><span> </span><br><span>     output &=
quot;\nrun pre-openvpn ping tests - targets must not be reachable=2E=2E=2E&=
quot;</span><br><span>@@ -523,10 +530,7 @@</span><br><span>     # compare w=
hether anything changed in ifconfig/route setup?</span><br><span>     outpu=
t &quot;save ifconfig+route&quot;</span><br><span>     get_ifconfig_route &=
gt;$LOGDIR/$SUF:ifconfig_route=2Etxt</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    if ! check_tentative_state $LOGDIR/$SUF:ifconfig_route=
=2Etxt; then</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        p=
rintf &quot;$outbuf&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        exit 1</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_tentat=
ive_state $LOGDIR/$SUF:ifconfig_route=2Etxt</span><br><span> </span><br><sp=
an>     if [ &quot;$expect_ifconfig4&quot; =3D &quot;-&quot; ]; then</span>=
<br><span>         output &quot;skip ifconfig+route check&quot;</span><br><=
span>@@ -564,10 +568,6 @@</span><br><span> </span><br><span>     output &qu=
ot;\nsave post-openvpn ifconfig + route=2E=2E=2E&quot;</span><br><span>    =
 get_ifconfig_route &gt;$LOGDIR/$SUF:ifconfig_route_post=2Etxt</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    if ! check_tentative_state $LO=
GDIR/$SUF:ifconfig_route_post=2Etxt; then</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        printf &quot;$outbuf&quot;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        exit 1</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    fi</span><br><span> </span><br><span>     out=
put -n &quot;compare pre- and post-openvpn ifconfig + route=2E=2E=2E&quot;<=
/span><br><span>     if diff $LOGDIR/$SUF:ifconfig_route_pre=2Etxt \</span>=
<br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2372?usp=3Demail">change 2372</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2372?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f=
49c835 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2372 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--WYYywzfJRFQ=--


--===============7746650931881802998==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7746650931881802998==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7746650931881802998==--

