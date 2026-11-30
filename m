Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA30606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cwCO3CLy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=myilveDa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AkUYP/UE;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=C+o4OyjE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EeUJVH245wMNtZTqpQOkNZz55fZUkHBeBcyHSAUuCGk=; b=cwCO3CLycawU0vgGMnVXpmQFEU
	xQaVNYr0q6+tYsndWLqeGehKmmn1/PB5oVCrlloPi6GzpF4T3PhVs3KsuGQQ2KD0kXB2mSm8bkxTh
	SRuK1+fFhMc5m4XQoEoCHxlrRGNna1YPvls6Yqs0W1B2dqfhWq8b8/yW/C9OzFcpdvrA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXxNo-000000000ap-2PWC;
	Mon, 30 Nov 2026 09:09:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXxNn-000000000aj-1QQo
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:09:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=chO4AVhAY9vEjtAd2cjAWF3CS8SQL6dySMeseK77v48=; b=myilveDaTcnUFNZq2t8AwtqSQX
 AJZiXaebkxKKtC11WnTPHGFjhGLyx+k5MyKH1lOJmN9Bej5Zz4tvrkV8i+hZeg3VOXlVDj2h3cqDx
 TMtgy21EfthqZ/UpcOo4c3lIuj0AqIeI1CVaQe0f6RezwooTsAdvVKNOrisACIuSEE10=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=chO4AVhAY9vEjtAd2cjAWF3CS8SQL6dySMeseK77v48=; b=AkUYP/UEZO0DJ4vYvbRcNfmlhr
 rLirdErltq4Nol8aFBDjYt+ek9yKE515JTosl7wFqfzfg2oeLVEUMJCUOW11HuAXPtdusJ2OVppBw
 vS/PPEfljZUpSeARAEmXok29KGpHmYYrITJc8LfwkJwVv1uQuGNzGxs+gf5Yh73Po8Y0=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXxNl-000000006Bf-3khH for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:09:11 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so5225767f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 01:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796029743; x=1796634543; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=chO4AVhAY9vEjtAd2cjAWF3CS8SQL6dySMeseK77v48=;
 b=C+o4OyjEqWwUboV2vqfKIh9b/rg+0WeiBqqPrgrSbqyV886gwfScms+l6BOUyy5zKc
 mo4Wu7YNJywRJSByiqmosxDeDb9Nnz5QuG3yiuGYSvhlCxNaWn+eE5Ph3TYscy9CWQT8
 s2j11ElBSNchYRnhbcyUtVV+D4MpVoTLshOoJFBkrQHMtzO6b+aVQeShGWrPFvPGMbvH
 iX/+1YxtvA4THeKfZDJgfLHK9JNLUQxv+yDi7NHD61RzTVaxOllIrf34RItI0Y+ETO1F
 koU4FIAD6HDJ80ZhC7ZHMbMBEgd8YvEt00EzLS2MCyf9k3D5yRlBwCZLoQMZlUHJvQhI
 9gaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796029743; x=1796634543;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=chO4AVhAY9vEjtAd2cjAWF3CS8SQL6dySMeseK77v48=;
 b=AYf1XyLw0WjEsDfU3o7cQfsb11XPIw0EVUPtLql+elaz9VzFGbNj7jiuOjRVdg9r50
 xwl++m0hTgSG8tVORLGfjk/mTSsDoo6ZyCISCttxmY98qw+rE33ZyOeMOe4u9h89pPeV
 KuHSMI26EWkRUyrFmiTXvu6Q1WN986QDJ+HypFD/kknLpuw7ed2SId7BMm9AOtfjlxxv
 sY6CD0PWsWFXOfygq2i7rgvP+KRaX9Zv8Oxl6eyW1h+2Z+YgzvhhUOT1OUKZjVxZcoec
 mKsLF9skreKGHyIbCx+bdhgPe/2wwY2FIL+2wvcdrhT4qEFbl4eTz1AZtgnFC3y3ftpr
 aQnw==
X-Gm-Message-State: APuU4Z+JeLQTaslkmTrJbAbt4MnC9Tpgkw2/A2auEoO4SVWn/GCS0wmT
 9AU+8j+lsxmV+ZcABycpTpm8i7O90jJiw6Jh0lGDXaM0h2kb93jB4b39wIw6OuVQsUJRsVUSgoE
 7tKBMXQpPgJTsFVA/OD9WjeCMUq6kyGsRglEFBOqXx4Qxi19KEUPrq52ZiEj0nnjJw5JlOD1O6h
 FRYYvEzw==
X-Gm-Gg: AZFdTZdlYMqQ83sYbgf+osaBL/h8yOKZIMxl/QflG/zCasQs/ZqisWRddJKoPXcEZNc
 T7X7fiAYb8RL+rJLA9ygn2cRSL+PZZjYst1KSkqvFRAnOcNjKikFf2uisD0ctxb3Cg/H3t6LXeN
 bkNZF2jWTmNQdcyyrExoLZ1fX5PHC17cGnxQjGDO7bF1Yy4xP5E1+ebW7khUzfdhjrtjXXnf3J1
 G2WrV+kktZhT/KGuZzRcoH6wjKlkSLMtFJe+sIKLnaHu1t2wD2OyNuunsKDwNHJbleNQAvRpiM+
 jZYrxRCoYTatlJmhBh0dbZu7Haa8bxFpO/6cLfq33sv2QEandKfcAnc0t0dkOHMbLqUKFPrJfCY
 DMSrkU2JMPrI6/BnDEzTWoK91IYGpMYI++AU7vyqOII0IIlGNw+4mIBHI45HEN1Hqojz9dxTBkI
 iFcqv7GtbVkBWHLsAIngDw3+Rw1INfUCSgAWG5LAe6pive6Tj3RlMqMTSYa2EjHdZ+tQTQT8ZtF
 vbYbKFA2ZueDGiLtB+am/tq6m0WyewHEHbclEmj5MEFGQ4ti0lP5aSpBOyNdn2aAMTKHzkKqkqT
 WUzXe5IjqlpabMKG30zrTU0NWzuzwBb/f3RC+qdVVxlrAeqHsY8ToSg3+BfsrtmVSaOeaJ+7ItH
 YXihBaZuFcn9x7NFf+Fd5MWXhBdJd66VmO59oNVDR4UNvnLNV8DJDJmMiOzgYna4RBRscnqDEmD
 OobIjTdsNuM63qs08=
X-Received: by 2002:a05:600c:6218:b0:4a0:1b14:e283 with SMTP id
 5b1f17b1804b1-4bb887c341dmr655364815e9.1.1796029743055; 
 Mon, 30 Nov 2026 01:09:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb905f1489sm622560515e9.0.2026.11.30.01.09.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:09:02 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 09:09:00 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Id346f35f6ce371b177af7454cd73d3eeccb8ed6c
X-Gerrit-Change-Number: 2235
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2235?usp=email>
X-Gerrit-Commit: 1da95a93ca25b1e79fad7c126685ad9263a7bd6f
In-Reply-To: <gerrit.1795207472000.Id346f35f6ce371b177af7454cd73d3eeccb8ed6c@gerrit.openvpn.net>
References: <gerrit.1795207472000.Id346f35f6ce371b177af7454cd73d3eeccb8ed6c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1MjA3NDcyMDAwLklkMzQ2ZjM1ZjZjZTM3MWIxNzdhZjc0NTRjZDczZDNlZWNjYjhlZDZjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <eadf3c356c0a27f6452da8b10fffaab7b703037d-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXxNl-000000006Bf-3khH
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: keep
 NRPT exclude data if one address family fails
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
Content-Type: multipart/mixed; boundary="===============3844251796393825892=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3844251796393825892==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CrqxRISYD7E="; charset=UTF-8

--CrqxRISYD7E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Heiko Hund=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2235?usp=
=3Demail )

The following approvals got outdated and were removed:
Code-Rev=
iew+2 by R=C4=83zvan Cojocaru


Change subject: openvpnserv: keep NRPT excl=
ude data if one address family fails
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

openvpnserv: keep NRPT exclude data if one addres=
s family fails

GetNrptExcludeData() skipped an interface completely if rea=
ding its
IPv4 or IPv6 name servers error'd, even if the other address famil=
y
had servers=2E

Use the name servers that could be read instead=2E

Chang=
e-Id: Id346f35f6ce371b177af7454cd73d3eeccb8ed6c
Signed-off-by: Heiko Hund <=
heiko@ist=2Eeigentlich=2Enet>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2235
Message-Id=
: <20261121094701=2E28638-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Emai=
l-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg41754=2Ehtml
Sig=
ned-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpnserv/in=
teractive=2Ec
1 file changed, 20 insertions(+), 14 deletions(-)


  git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/35/2235/3

diff -=
-git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec
in=
dex 5133544=2E=2E240aeaf 100644
--- a/src/openvpnserv/interactive=2Ec
+++ b=
/src/openvpnserv/interactive=2Ec
@@ -2553,11 +2553,15 @@
         /* Get th=
e IPv4 DNS servers */
         DWORD v4_addrs_size =3D sizeof(data[0]=2Eadd=
resses);
         err =3D GetItfDnsServersV4(v4_itf, data[i]=2Eaddresses, &=
v4_addrs_size);
-        if (err && err !=3D ERROR_FILE_NOT_FOUND)
+       =
 if (err)
         {
-            MsgToEventLog(M_SYSERR, L"%S: could not r=
ead interface %s v4 name servers (%ld)",
-                          __func_=
_, itf_guid, err);
-            goto next_itf;
+            if (err !=3D ER=
ROR_FILE_NOT_FOUND)
+            {
+                MsgToEventLog(M_SYSERR,=
 L"%S: could not read interface %s v4 name servers (%ld)",
+               =
               __func__, itf_guid, err);
+            }
+            data[i=
]=2Eaddresses[0] =3D '\0';
+            v4_addrs_size =3D 0;
         }
 
 =
        /* Get the IPv6 DNS servers, if there's space left */
@@ -2566,19 +=
2570,21 @@
         if (v6_addrs_size > NRPT_ADDR_SIZE)
         {
        =
     HKEY v6_itf;
-            if (RegOpenKeyExW(v6_itfs, itf_guid, 0, KEY_=
READ, &v6_itf) !=3D NO_ERROR)
+            err =3D RegOpenKeyExW(v6_itfs, i=
tf_guid, 0, KEY_READ, &v6_itf);
+            if (!err)
             {
-    =
            MsgToEventLog(M_SYSERR, L"%S: could not open interface %s v6 re=
gistry key",
-                              __func__, itf_guid);
-         =
       goto next_itf;
+                err =3D GetItfDnsServersV6(v6_itf, v=
6_addrs, &v6_addrs_size);
+                RegCloseKey(v6_itf);
           =
  }
-            err =3D GetItfDnsServersV6(v6_itf, v6_addrs, &v6_addrs_siz=
e);
-            RegCloseKey(v6_itf);
-            if (err && err !=3D ERRO=
R_FILE_NOT_FOUND)
+            if (err)
             {
-                Msg=
ToEventLog(M_SYSERR, L"%S: could not read interface %s v6 name servers (%ld=
)",
-                              __func__, itf_guid, err);
-             =
   goto next_itf;
+                if (err !=3D ERROR_FILE_NOT_FOUND)
+    =
            {
+                    MsgToEventLog(M_SYSERR, L"%S: could not =
read interface %s v6 name servers (%ld)",
+                                =
  __func__, itf_guid, err);
+                }
+                v6_addrs[0]=
 =3D '\0';
+                v6_addrs_size =3D 0;
             }
           =
  if (v4_addrs_size && v6_addrs_size)
             {

-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2235?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: Id346f35f6ce371b177af7454cd73d3eeccb8=
ed6c
Gerrit-Change-Number: 2235
Gerrit-PatchSet: 3
Gerrit-Owner: Heiko Hund=
 <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eor=
g>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--CrqxRISYD7E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Heik=
o Hund=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2235?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">openv=
pnserv: keep NRPT exclude data if one address family fails<br><br>GetNrptEx=
cludeData() skipped an interface completely if reading its<br>IPv4 or IPv6 =
name servers error&#39;d, even if the other address family<br>had servers=
=2E<br><br>Use the name servers that could be read instead=2E<br><br>Change=
-Id: Id346f35f6ce371b177af7454cd73d3eeccb8ed6c<br>Signed-off-by: Heiko Hund=
 &lt;heiko@ist=2Eeigentlich=2Enet&gt;<br>Acked-by: Razvan Cojocaru &lt;razv=
anc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2235<br>Message-Id: &lt;20261121094701=2E28638-1-gert@greenie=2Emuc=2E=
de&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourc=
eforge=2Enet/msg41754=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greeni=
e=2Emuc=2Ede&gt;<br>---<br>M src/openvpnserv/interactive=2Ec<br>1 file chan=
ged, 20 insertions(+), 14 deletions(-)<br><br></pre><pre class=3D"blocks" s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/35/2235/3</pre><pre=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>d=
iff --git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/interactive=
=2Ec</span><br><span>index 5133544=2E=2E240aeaf 100644</span><br><span>--- =
a/src/openvpnserv/interactive=2Ec</span><br><span>+++ b/src/openvpnserv/int=
eractive=2Ec</span><br><span>@@ -2553,11 +2553,15 @@</span><br><span>      =
   /* Get the IPv4 DNS servers */</span><br><span>         DWORD v4_addrs_s=
ize =3D sizeof(data[0]=2Eaddresses);</span><br><span>         err =3D GetIt=
fDnsServersV4(v4_itf, data[i]=2Eaddresses, &amp;v4_addrs_size);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        if (err &amp;&amp; err !=
=3D ERROR_FILE_NOT_FOUND)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (err)</span><br><span>         {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-            MsgToEventLog(M_SYSERR, L&quot;%S: =
could not read interface %s v4 name servers (%ld)&quot;,</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-                          __func__, itf_=
guid, err);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
  goto next_itf;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         if (err !=3D ERROR_FILE_NOT_FOUND)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                MsgToEventLog(M_SYSERR, L&quot;%S: could =
not read interface %s v4 name servers (%ld)&quot;,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                              __func__, itf_=
guid, err);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            da=
ta[i]=2Eaddresses[0] =3D &#39;\0&#39;;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            v4_addrs_size =3D 0;</span><br><span>       =
  }</span><br><span> </span><br><span>         /* Get the IPv6 DNS servers,=
 if there&#39;s space left */</span><br><span>@@ -2566,19 +2570,21 @@</span=
><br><span>         if (v6_addrs_size &gt; NRPT_ADDR_SIZE)</span><br><span>=
         {</span><br><span>             HKEY v6_itf;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            if (RegOpenKeyExW(v6_itfs, itf_=
guid, 0, KEY_READ, &amp;v6_itf) !=3D NO_ERROR)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            err =3D RegOpenKeyExW(v6_itfs, itf_g=
uid, 0, KEY_READ, &amp;v6_itf);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            if (!err)</span><br><span>             {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                MsgToEventLog(M_=
SYSERR, L&quot;%S: could not open interface %s v6 registry key&quot;,</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                           =
   __func__, itf_guid);</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                goto next_itf;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                err =3D GetItfDnsServersV6(v6_itf, v6_addrs, &=
amp;v6_addrs_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                RegCloseKey(v6_itf);</span><br><span>             }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-            err =3D GetItfDns=
ServersV6(v6_itf, v6_addrs, &amp;v6_addrs_size);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-            RegCloseKey(v6_itf);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            if (err &amp;&amp; err !=
=3D ERROR_FILE_NOT_FOUND)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            if (err)</span><br><span>             {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                MsgToEventLog(M_SYSERR,=
 L&quot;%S: could not read interface %s v6 name servers (%ld)&quot;,</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                            =
  __func__, itf_guid, err);</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                goto next_itf;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                if (err !=3D ERROR_FILE_NOT_FOUND)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                    MsgToEven=
tLog(M_SYSERR, L&quot;%S: could not read interface %s v6 name servers (%ld)=
&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
                      __func__, itf_guid, err);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                v6_addrs[0] =3D &#39;\0&#39;;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                v6_addr=
s_size =3D 0;</span><br><span>             }</span><br><span>             i=
f (v4_addrs_size &amp;&amp; v6_addrs_size)</span><br><span>             {</=
span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2235?usp=3Demail">change 2235</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2235?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: Id346f35f6ce371b177af7454cd73d3=
eeccb8ed6c </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2235 <=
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
--CrqxRISYD7E=--


--===============3844251796393825892==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3844251796393825892==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3844251796393825892==--

